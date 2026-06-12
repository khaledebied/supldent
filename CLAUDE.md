# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Commands

```bash
# Dependencies
flutter pub get

# Code generation — MUST run after editing any @injectable/@freezed/@JsonSerializable model or @AutoRoute page
flutter pub run build_runner build --delete-conflicting-outputs

# Localization — run after editing lib/l10n/intl_en.arb or intl_ar.arb
dart run intl_utils:generate

# Run (pick flavor)
flutter run -t lib/main.dart --flavor dev   --dart-define-from-file=.run/json/dev.json
flutter run -t lib/main.dart --flavor stage --dart-define-from-file=.run/json/stage.json
flutter run -t lib/main.dart --flavor prod  --dart-define-from-file=.run/json/prod.json

# Build APK
flutter build apk --release --flavor dev   --dart-define-from-file=.run/json/dev.json
flutter build apk --release --flavor stage --dart-define-from-file=.run/json/stage.json
flutter build apk --release --flavor prod  --dart-define-from-file=.run/json/prod.json

# Tests & analysis
flutter test
flutter analyze


```

## Architecture

Clean Architecture, feature-module layout under `lib/features/`. Every feature has three layers:

```
features/<name>/
  data/
    data_source/      # concrete API calls via Dio (abstract + impl pair)
    repositories/     # repository implementations
    models/           # @JsonSerializable data models (generate .g.dart)
  domain/
    entity/
    repositories/     # abstract repository interfaces
    use_cases/        # one UseCase<ReturnType, Params> per operation
    models/           # domain-only models (no JSON annotations)
  presentation/
    manager/
      <name>_cubit/   # BLoC/Cubit + State files
      router/         # @AutoRoute declarations for this feature
    pages/            # full screens
      page_directory/   # one per page, contains page.dart + subwidgets
        page_name.dart  # ( e.g. LoginPage) defines the widget and UI
        page_name_controller.dart  # handles page-specific logic (e.g. form validation) ( e.g. LoginController)
        page_name_imports.dart      # barrel file for page.dart (e.g. login_page_imports.dart)
        widgets/          # page-scoped widgets
         widget_name.dart   # (e.g. LoginButton) defines a reusable widget used only in this page
         widget_feature_name_imports.dart  # barrel file for page-scoped widgets (e.g. login_page_widgets_imports.dart)
    widgets/          # feature-scoped widgets
```

Mason generates this skeleton exactly. New features should follow it without deviation.

## Key Patterns

### State management

Use `BaseBloc<T>` (`lib/core/bloc/base_bloc/`) for full loading/success/failure lifecycle — call `loadingState()`, `successState(data)`, `failedState(error, callback)`. Use `GenericCubit<T>` (`lib/core/bloc/generic_cubit/`) for simple UI state that doesn't need the full error lifecycle.

`DeviceCubit` (`lib/core/bloc/device_cubit/`) is the single source of truth for theme, locale, network status, auth, and device flags. Do not store these elsewhere.

Global providers are wired in `lib/core/helpers/general_providers.dart` and injected at app root in `lib/my_app.dart`.

### Cubit logic [IMPORTANT]

**Rule: ALL blocs and cubits are pure state holders — zero business logic inside them.**

Use `GenericCubit<T>` (aliased as `GenericBloc<T>`) for all state. Create a named subclass per feature so types are distinct for `BlocProvider` / `context.read<>()`:

```dart
// Pure state holder — NO methods beyond what GenericBloc provides
class CatalogBloc extends GenericBloc<CatalogState> {
  CatalogBloc() : super(CatalogState.loading);
}
```

For features that need loading + data + error in one builder, create a dedicated state class:

```dart
class CatalogState {
  final bool isLoading;
  final bool hasError;
  final ProductsPageEntity data;
  const CatalogState({...});
  static const CatalogState loading = CatalogState(isLoading: true);
  CatalogState copyWith({...}) => ...;
}
```

The controller is the ONLY place that calls use cases and updates state:

```dart
class CatalogPageController {
  late final CatalogBloc catalogBloc;
  // ... other cubits created directly (no getIt for pure state holders)
  // ... only AddToCartCubit (shared, with dependencies) comes from getIt

  void init() {
    catalogBloc = CatalogBloc();           // created directly
    cartCubit   = getIt<AddToCartCubit>(); // from DI — has use case dependencies
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    catalogBloc.onUpdateData(CatalogState.loading);
    final result = await getIt<GetProductsUseCase>()(params);
    result.when(
      isSuccess: (data) => catalogBloc.onUpdateData(CatalogState(data: data!)),
      isError:   (_)    => catalogBloc.onUpdateData(CatalogState.error),
    );
  }
}
```

**DI registration:** Only register classes that have injected dependencies (use cases, repositories, data sources). Pure state-holder blocs/cubits are created directly by the controller — do NOT register them in `di.config.dart`.

**Routing pattern:** Every feature router uses `var featureRoute = <AutoRoute>[...]` (a mutable list) and is spread into `AppRouter.routes` with `...featureRoute`. Never use `final` or `const` for route lists.

```dart
// feature/presentation/manager/router/router.dart
import 'package:auto_route/auto_route.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';

var catalogRoute = <AutoRoute>[
  AdaptiveRoute(page: CatalogRoute.page),
  AdaptiveRoute(page: SearchRoute.page),
];
```

**Page pattern:** `MultiBlocProvider` wraps the `Scaffold`, providing all cubits via `BlocProvider.value`. The page owns no logic — all callbacks delegate to `_controller`.

### HTTP & error handling

All HTTP goes through action singletons (`Get`, `Post`, `Put`, `Patch`, `Delete` in `lib/core/http/dio_helper/actions/`). Each returns `MyResult<Response>` — a Freezed union of `isSuccess` / `isError`. **This project uses `MyResult<T>` instead of `Either<L,R>`; never introduce Either.**

Error types are in `lib/core/errors/` (`BadRequestError`, `UnauthorizedError`, `ForbiddenError`, `NotFoundError`, `ConflictError`, `TimeoutError`, `CancelError`, `ConnectionError`, `FormatError`, `CustomError`, `UnknownError`). Map Dio status codes to these in `handle_errors.dart`; do not throw raw exceptions from the HTTP layer.

### Dependency injection

Annotate with `@injectable`, `@singleton`, or `@lazySingleton`. After any annotation change, run `build_runner` — it regenerates `lib/core/helpers/di.config.dart`. Retrieve instances via `getIt<T>()`.

### Routing

Annotate page classes with `@RoutePage()`. Declare routes in the nearest `router.dart` for that feature (`presentation/manager/router/router.dart`), then **spread** into `lib/core/routes/router.dart`. Never use raw `Navigator.push` — always use typed routes.

**Every feature router MUST follow this exact pattern:**
```dart
// Import only auto_route + gr.dart (never import page files directly)
import 'package:auto_route/auto_route.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';

var featureNameRoute = <AutoRoute>[   // var, not final/const; list, not single object
  AdaptiveRoute(page: SomeRoute.page),
  AdaptiveRoute(page: AnotherRoute.page),
];
```

Then in `lib/core/routes/router.dart`:
```dart
...featureNameRoute,   // always spread, never add as single item
```

Run `build_runner` to regenerate `*.gr.dart` after any `@RoutePage` change. For manual registration, add to `router_imports.gr.dart`: import alias `_iN`, pagesMap entry, and route class at end of file.

## review notes [IMPORTANT]
- Be sure you are use a reusable widget instead of creating a new one, check the core widgets in `lib/core/widgets/` before creating a new widget, this promotes consistency and reduces code duplication across the codebase.
- Be sure to review the code for each feature you work on, and ensure it adheres to the architectural patterns and code style outlined in this document. If you introduce new patterns or make architectural changes, update this file accordingly to reflect those changes for future reference.
- in page/ directory, the page.dart should only contain the UI code for the page, while the page_name_controller.dart should handle any logic related to that page (e.g. form validation, API calls). This separation of concerns helps keep the code organized and maintainable.
- When working with state management, prefer using `BaseBloc<T>` for features that require a full loading/success/failure lifecycle, and `GenericCubit<T>` for simpler UI state that doesn't need the full error lifecycle. This helps keep the state management consistent across the codebase and makes it easier for other developers to understand which state management approach is being used in each feature.
- Always separate widgets into their own files within the `widgets/` directory of each feature, rather than nesting them within the page.dart file. This promotes reusability and keeps the page.dart file focused on the overall layout and structure of the page.
- you need to follow naming conventions consistently throughout the codebase. For example, when naming files, use snake_case (e.g. `login_page.dart`, `user_repository.dart`) and for classes, use PascalCase (e.g. `LoginPage`, `UserRepository`). This consistency helps improve readability and makes it easier for developers to navigate the codebase.
- keep this file updated with any architectural changes or new patterns introduced in the codebase.
- you need to follow screen utils instructions to make all pages responsive and adaptive to different screen sizes. This includes using the appropriate extensions for width, height, font size, and radius (e.g. `.w`, `.h`, `.sp`, `.r`) instead of hardcoding pixel values. This ensures that the app looks good on all devices and provides a consistent user experience.

### Localization

Strings live in `lib/l10n/intl_en.arb` (English) and `intl_ar.arb` (Arabic). After editing, run `dart run intl_utils:generate` to update `lib/generated/intl/`. Reference strings via the generated `S.of(context).keyName`. RTL detection: use `str.isRTL` (extension on String, `lib/core/extensions/string_helper_extension.dart`).

### Environments

Three flavors: `dev`, `stage`, `prod`. Runtime config is injected via `--dart-define-from-file` and read through `lib/env/dart_environment_config_reader.dart`. Never hard-code base URLs or API keys — add them to `.run/json/{env}.json` and read via `EnvironmentConfigReader`.

### Theming & responsive layout

Light/dark themes extend `AppTheme` (`lib/core/theme/themes/`). Colors are accessed via `AppColors` context extension (`lib/core/theme/colors/`) — never hard-code color values. All sizes use `flutter_screenutil` extensions (`.w`, `.h`, `.sp`, `.r`) — never use raw pixel values.

Font family throughout: `IBMPlexArabic`.

### Shared services (all via GetIt)

| Service              | Location                                    | Purpose                        |
|----------------------|---------------------------------------------|--------------------------------|
| `StorageHelper`      | `core/helpers/storage_helper.dart`          | SharedPreferences wrapper      |
| `LoadingHelper`      | `core/helpers/loading_helper.dart`          | show/hide loading dialog       |
| `AppSnackBar`        | `core/helpers/app_snack_bar_service.dart`   | success/error/warning toasts   |
| `EncryptionService`  | `core/helpers/encrypt_services.dart`        | AES encrypt/decrypt            |
| `GlobalNotification` | `core/helpers/global_notification.dart`     | Firebase + local push          |
| `ShareServices`      | `core/helpers/share_services.dart`          | deep links, phone, email, share|
| `FileService`        | `core/helpers/file_service.dart`            | file pick/read/write           |
| `Validator`          | `core/helpers/validator.dart`               | reusable input validation      |

### Asset references

All asset paths are centralised in `lib/res.dart` (auto-generated). Reference images/icons/gifs via `Res.` constants — never write string paths inline.

### Core widgets

Reusable widgets live in `lib/core/widgets/`. Prefer them over custom implementations:
- `GenericTextField` — styled text input
- `AppTextButton` / `LoadingButton` — buttons (see Button conventions below)
- `AsyncButton` — button with built-in async loading state (see Button conventions below)
- `AppOrderCard` — order list card with status colour stripe, buyer info, amount
- `AppProductCard` — seller product list card with swipe-delete/pause, 3-dot menu, confirm dialog
- `ProductCardWidget` — buyer-facing product card with image, rating, price, animated cart button (`lib/core/widgets/product_card_widget.dart`); uses `CartButtonState` from `lib/core/enums/cart_button_state.dart`
- `AppFilterChip` — single animated filter chip (active colour + shadow)
- `AppFilterChipList<T>` — generic horizontal scrollable row of filter chips
- `StockBadgeWidget` — coloured stock availability label (متاح / محدود / نفذ)
- `CachedImage` — network image with cache
- `SvgIconWrapper` — SVG rendering
- `CustomExceptionPage` — error screen
- `CustomOtpWidget` — OTP input
- `DefaultAppBar` — standard app bar
- `AuthScaffoldWidget` — auth screen scaffold
- Bottom sheet helpers in `core/widgets/bottom_sheet_views/`
- Shimmer skeletons in `core/widgets/shimmers/`

**`AppFilterChipList<T>` usage pattern:**
```dart
AppFilterChipList<OrderStatus?>(
  items: [(null, 'الكل'), (OrderStatus.newOrder, 'جديد'), ...],
  selected: currentFilter,          // nullable T is fine
  onSelected: cubit.onUpdateData,
  activeColor: colors.primary,
)
```
Feature-specific wrappers (`OrderStatusFilterTabWidget`, `ProductFilterChipWidget`) are thin delegates — add new filter rows by using `AppFilterChipList` directly.

**`AppOrderCard` / `AppProductCard`** own all layout, colours and interactions. Pass `onTap` / callbacks from the feature layer; never duplicate the card UI inside a feature.
- add bottom sheet for ( success, error, warning) in `core/widgets/bottom_sheet_views/` and use it instead of the snack bar for better UX make it more consistent and visually appealing.
- add shimmer skeletons for loading states in `core/widgets/shimmers/` and use them across the app to indicate loading content, this provides a better user experience by giving visual feedback while data is being fetched.
- add a custom exception page in `core/widgets/custom_exception_page.dart` and use it to display error states in the app, this helps maintain a consistent look and feel for error handling and provides a better user experience when something goes wrong.
- add an DYNAMIC empty page widget in `core/widgets/empty_page.dart` and use it to display empty states in the app, this helps maintain a consistent look and feel for empty state handling and provides a better user experience when there is no data to display.

### Button conventions [IMPORTANT]

**Never use raw Flutter button widgets** (`TextButton`, `ElevatedButton`, `OutlinedButton`) directly in feature code. Always use the core reusable buttons from `lib/core/widgets/`.

#### `AsyncButton` — for any button that triggers an async operation
`lib/core/widgets/async_button.dart`

Use `AsyncButton` whenever the button's `onPressed` calls an API, writes a file, or does any work that has a delay. It owns its own loading state — no `isLoading` field needed in the cubit or state class.

Visual style matches `AppTextButton` exactly: pill shape (`borderRadius: 30`), height `45.h`, `s16_w500` text, `ClipRRect` clipping. Do not override height unless you have a specific compact need (e.g. AppBar action).

```dart
// Standard full-width async button — matches AppTextButton style
AsyncButton(
  text: 'نشر المنتج',
  bgColor: colors.sellerOrange,
  txtColor: colors.white,
  enabled: state.canPublish,   // external domain validation only
  onPressed: () => _controller.onPublish(context),  // must be Future<void>
)

// Compact AppBar action — override width/height/textSize only
AsyncButton(
  text: 'نشر',
  bgColor: Colors.transparent,
  txtColor: colors.tealColor,
  height: 36,
  width: 72,
  textSize: 14,
  onPressed: () => _controller.onPublish(context),
)
```

While the future runs: spinner replaces label, taps are ignored, opacity drops to 45%.  
`enabled: false` dims the button before it is even tapped (form validation, empty state, etc.).  
**Do NOT add `isLoading` to the cubit/state** when using `AsyncButton` — the widget owns that state.  
**Do NOT add a custom `borderRadius`** — the pill shape is enforced by `Dimens.buttonBorderRadius` (30) to stay consistent with all other app buttons.

| Use case | Widget |
|---|---|
| Any async action (API, file I/O, navigation with result) | `AsyncButton` |
| Full-width non-async primary | `AppTextButton.maxPrimary` / `AppTextButton.maxCustom` |
| Compact non-async (dialog action, AppBar label) | `AppTextButton.minCustom(bgColor: transparent, txtColor: ...)` |

**Dialog / alert actions** → `AppTextButton.minCustom(bgColor: Colors.transparent, txtColor: ...)` — never bare `TextButton`.

**AppBar text actions** → `AsyncButton(width: 72, height: 36, textSize: 14, bgColor: transparent, ...)` if async; `AppTextButton.minCustom(...)` if instant.

**Disabled state on `AppTextButton`:** pass `onPressed: null` and manually adjust `bgColor.withValues(alpha: 0.4)`, since `AppTextButton.maxCustom` has no built-in `enabled` parameter.

### Dialog / popup background [IMPORTANT]

All `AlertDialog`, `showModalBottomSheet`, and `PopupMenuButton` calls must explicitly set a white background:
- `AlertDialog`: add `backgroundColor: colors.white, surfaceTintColor: Colors.transparent, titleTextStyle: ..., contentTextStyle: ...`
- `showModalBottomSheet`: add `backgroundColor: Colors.white` (or `Colors.transparent` only when the content widget sets its own white container)
- `PopupMenuButton`: add `color: colors.white`
- Always set explicit text colors on `PopupMenuItem` children — the app theme uses `brightness: Brightness.dark` which defaults text to white.

## Code Style

Enforced via `analysis_options.yaml`:
- Always declare return types (`always_declare_return_types`)
- Annotate overrides (`annotate_overrides`)
- No dynamic calls (`avoid_dynamic_calls`)
- Null checks: use `str.isBlank` / `str.isNotBlank` (String extension) and `list.isNullOrEmpty` — not raw `== null` checks on strings/lists

## Code Generation Map

| Annotation / Change                | Generates              | Command                          |
|------------------------------------|------------------------|----------------------------------|
| `@JsonSerializable`                | `*.g.dart`             | `build_runner`                   |
| `@freezed`                         | `*.freezed.dart`       | `build_runner`                   |
| `@RoutePage` / `@AutoRouterConfig` | `*.gr.dart`            | `build_runner`                   |
| `@injectable` / `@singleton`       | `di.config.dart`       | `build_runner`                   |
| `.arb` file edits                  | `lib/generated/intl/`  | `dart run intl_utils:generate`   |

Generated files (`*.g.dart`, `*.freezed.dart`, `*.gr.dart`) are excluded from the analyzer — never edit them manually.

## Design system & UI patterns

### Brand
- Target primary color: `#963eeb` (purple) — update `AppLightColors.primary` / `AppDarkColors.primary` when design finalises.
- Reference design (onboarding / role selection): https://i.pinimg.com/736x/df/1f/cf/df1fcf09c9d44122cebdbc99cf1521e8.jpg

### Established UI patterns [APPLY ONLY WHERE APPROPRIATE]

These patterns are already live in the codebase. **Do not retrofit them onto pages that don't need them** (e.g. data-heavy dashboards, list screens, settings). Apply them only to screens whose purpose fits the pattern — see the "when to use" column.

#### 1 — Subtle gradient backdrop  
*When to use:* informational / waiting / selection screens with no form (onboarding, role selection, seller-pending, maintenance).

```dart
// Full-screen Stack — three layers
Stack(
  children: [
    // Layer 1: top-to-background gradient
    Positioned.fill(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              colors.primary.withValues(alpha: 0.08),
              colors.background,
            ],
            stops: const [0.0, 0.5],
          ),
        ),
      ),
    ),
    // Layer 2: decorative circles (always two — top-end + bottom-start)
    Positioned(top: -80.r, right: -80.r,
      child: _DecorativeCircle(size: 220.r, color: colors.primary.withValues(alpha: 0.06))),
    Positioned(bottom: -60.r, left: -60.r,
      child: _DecorativeCircle(size: 180.r, color: colors.secondary.withValues(alpha: 0.06))),
    // Layer 3: SafeArea content
    SafeArea(child: /* page content */),
  ],
)
```

Pages using this: `OnboardingPage`, `RoleSelectionPage`, `LoginPage`, `SellerPendingPage`.

---

#### 2 — Gradient header + white rounded card  
*When to use:* auth flow screens that have a logo/identity moment at the top and a form or action list below (splash → login → complete-profile).

```dart
Scaffold(
  backgroundColor: colors.white,   // matches card bottom edge
  body: Stack(
    children: [
      // Full gradient background (card overlays the lower half)
      Positioned.fill(child: Container(decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft, end: Alignment.bottomRight,
          colors: [colors.primary, colors.primaryLight],
        ),
      ))),
      // Decorative circles — white-tinted on the dark gradient
      Positioned(top: -80.r, right: -80.r,
        child: _DecorativeCircle(size: 220.r, color: Colors.white.withValues(alpha: 0.08))),
      Positioned(top: 160.h, left: -60.r,
        child: _DecorativeCircle(size: 160.r, color: Colors.white.withValues(alpha: 0.05))),
      // Content
      SafeArea(
        child: Column(
          children: [
            // Header — sits on gradient; text is white
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(children: [
                SizedBox(height: 36.h),
                /* logo / icon / back button */,
                SizedBox(height: 16.h),
                Text(title, style: AppTextStyle.s22_w700(color: Colors.white)),
                SizedBox(height: 6.h),
                Text(subtitle, style: AppTextStyle.s14_w400(
                    color: Colors.white.withValues(alpha: 0.80))),
                SizedBox(height: 32.h),
              ]),
            ),
            // White card — covers gradient from midpoint down
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(28.r),
                    topRight: Radius.circular(28.r),
                  ),
                ),
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: /* form / buttons */,
                ),
              ),
            ),
          ],
        ),
      ),
    ],
  ),
)
```

Pages using this: `SplashPage`, `CompleteProfilePage`.

**Rules for the header section:**
- Logo: white circle container (72–80.r), `BoxShape.circle`, white `BoxShadow` — use `Res.splashLogo` or `Res.removeBgLogo`.
- Back button (when needed): `IconButton(icon: Icon(Icons.arrow_back_rounded, color: Colors.white))` — no `AppBar`.
- Role-icon badge (complete-profile): frosted-glass `Container` — `color: Colors.white.withValues(alpha: 0.2)`, `BorderRadius.circular(20.r)`, white icon inside.
- All header text: `Colors.white` / `Colors.white.withValues(alpha: 0.80)` — never `colors.textColor` on the gradient.

---

#### 3 — Elevated primary-action button (glow shadow)  
*When to use:* the single main CTA on any page that uses pattern 1 or 2. Wrap `AppTextButton.maxCustom`, `AppTextButton.maxPrimary`, or `AsyncButton` in this container.

```dart
Container(
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(30.r),
    boxShadow: [
      BoxShadow(
        color: buttonColor.withValues(alpha: 0.35),
        blurRadius: 16,
        offset: const Offset(0, 6),
      ),
    ],
  ),
  child: AppTextButton.maxCustom(/* or AsyncButton, maxPrimary */),
)
```

**Do not apply this wrapper to secondary buttons, dialog actions, or buttons inside dense list items.**

---

#### 4 — Triple-ring icon (waiting / trust states)  
*When to use:* full-page states where a single icon is the visual focal point (seller-pending, maintenance, success/error screens). Do not use inside cards or lists.

```dart
Stack(
  alignment: Alignment.center,
  children: [
    Container(width: 150.r, height: 150.r,
      decoration: BoxDecoration(shape: BoxShape.circle,
        color: colors.primary.withValues(alpha: 0.06))),
    Container(width: 116.r, height: 116.r,
      decoration: BoxDecoration(shape: BoxShape.circle,
        color: colors.primary.withValues(alpha: 0.10))),
    Container(
      width: 84.r, height: 84.r,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [colors.primary, colors.primaryLight],
            begin: Alignment.topLeft, end: Alignment.bottomRight),
        shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: colors.primary.withValues(alpha: 0.35),
            blurRadius: 20, offset: Offset(0, 8))],
      ),
      child: Icon(theIcon, color: Colors.white, size: 40.r),
    ),
  ],
)
```

Pages using this: `SellerPendingPage`.

---

#### 5 — Animated splash logo with pulse rings  
*When to use:* splash screen only (`SplashLogoWidget`). Do not copy this into other pages.

Implementation: `lib/features/splash/presentation/widgets/splash_logo_widget.dart`  
- `_entrance` controller (1100 ms): `Curves.elasticOut` scale + fade + slide.  
- `_pulse` controller (2600 ms, repeat): three `_PulseRing` widgets at 0 / 0.33 / 0.66 phase offset, expanding and fading outward.

---

#### 6 — Role / selection card  
*When to use:* two-option or multi-option selection screens (role selection, plan selection, etc.).

Implementation: `lib/features/onboarding/presentation/widgets/role_card_widget.dart`  
Key properties: white card, `borderRadius: 20.r`, gradient icon container (56×56, `borderRadius: 14.r`), animated glow shadow on selection, `AlignmentDirectional.topEnd` checkmark badge with `Curves.elasticOut`.  
Wrap each card in `Expanded` inside a `SingleChildScrollView` column so the layout scrolls on small screens instead of overflowing.

---

### Decision guide — which pattern to pick?

| Screen type | Pattern |
|---|---|
| Branding / auth splash (logo entrance only) | 2 — Gradient header + white card |
| Auth forms + informational / waiting / selection | 1 — Subtle gradient backdrop |
| Full-page focal icon (pending, error) | 1 + 4 (triple-ring icon) |
| Splash | 2 gradient (full) + 5 (animated logo) |
| Any primary CTA button on above pages | 3 — Glow shadow wrapper |
| Dashboard / list / settings / detail | Plain `colors.background` — no gradient pattern |

### Color system [IMPORTANT]

All color values must come from `AppColors` — **never hardcode `Color(0xFF...)` inline anywhere**.

**`AppColors` has NO static const colors.** All colors are abstract instance getters implemented by `AppLightColors` and `AppDarkColors`.

**Always access colors through context:**
```dart
final colors = AppColors.of(context);          // in build() methods — preferred
AppColors.fixedColors.colorName                // no-context helpers (services, static methods)
AppColors.noContextInstance.colorName          // no-context with theme awareness
```

**All color getters** (defined in `AppColors`, implemented in both `AppLightColors` and `AppDarkColors`):

*Core UI:*
`primary`, `primaryLight`, `secondary`, `tealColor`, `accent`, `background`, `white`, `appBarColor`, `greyWhite`, `textColor`, `profileTextColor`, `textGreyColor`, `subTextGreyColor`, `answerColor`, `black`, `blackOpacity`, `disableGray`, `disableButton`, `green`, `dangerColor`

*Snack bar:*
`snackBarGreenSuccess`, `snackBarRedError`, `snackBarYellowAlert`

*Stock alert (differs in dark mode):*
`stockWarnBg` (light: #FFF8E1 / dark: #1E1500), `stockWarnBorder` (light: #FFE082 / dark: #5D4E00)

*Seller dashboard (same in light and dark — brand-specific):*
`sellerOrange` (#E67E22), `sellerOrangeDark` (#D35400), `sellerOrangeLight` (#F39C12), `sellerAmberGradientStart` (#FFA000), `sellerAmberGradientEnd` (#FF6F00), `sellerDeepOrange` (#E65100), `sellerPendingBannerStart` (#FF8F00), `sellerNavy` (#1A2B4A)

*Order status (same in light and dark):*
`orderStatusNew` (→ sellerOrange), `orderStatusConfirmed` (#26C6DA), `orderStatusProcessing` (#5C6BC0), `orderStatusShipped` (#1565C0), `orderStatusDelivered` (→ snackBarGreenSuccess), `orderStatusCancelled` (→ snackBarRedError)

**Helper method pattern** — when a private helper method needs colors, pass it as a parameter:
```dart
// DO
Color _statusColor(OrderStatus status, AppColors colors) { ... }
// called as: _statusColor(order.status, colors)

// DON'T use AppColors.of(context) inside a non-build helper method
```

### Enum conventions [IMPORTANT]

All enums live in `lib/core/enums/` — one file per enum, imported wherever needed.

| File | Enum | Used in |
|---|---|---|
| `order_status.dart` | `OrderStatus` | seller dashboard, orders |
| `chart_period.dart` | `ChartPeriod` | revenue chart |
| `pending_order_time_filter.dart` | `PendingOrderTimeFilter` | all-pending-orders page |
| `stock_urgency_filter.dart` | `StockUrgencyFilter` | low-stock page |
| `user_role.dart` | `UserRole` | auth, onboarding |

`order_entity.dart` and `chart_period_cubit.dart` re-export their respective core enums so existing import paths keep working.

## review notes [IMPORTANT]
- Be sure to review the code for each feature you work on, and ensure it adheres to the architectural patterns and code style outlined in this document. If you introduce new patterns or make architectural changes, update this file accordingly to reflect those changes for future reference.
- in page/ directory, the page.dart should only contain the UI code for the page, while the page_name_controller.dart should handle any logic related to that page (e.g. form validation, API calls). This separation of concerns helps keep the code organized and maintainable.
- When working with state management, prefer using `BaseBloc<T>` for features that require a full loading/success/failure lifecycle, and `GenericCubit<T>` for simpler UI state that doesn't need the full error lifecycle. This helps keep the state management consistent across the codebase and makes it easier for other developers to understand which state management approach is being used in each feature.
- Always separate widgets into their own files within the `widgets/` directory of each feature, rather than nesting them within the page.dart file. This promotes reusability and keeps the page.dart file focused on the overall layout and structure of the page.
- you need to follow naming conventions consistently throughout the codebase. For example, when naming files, use snake_case (e.g. `login_page.dart`, `user_repository.dart`) and for classes, use PascalCase (e.g. `LoginPage`, `UserRepository`). This consistency helps improve readability and makes it easier for developers to navigate the codebase.

keep this file updated with any architectural changes or new patterns introduced in the codebase.
It serves as the single source of truth for how to work with this project effectively.

## Buyer Home Feature [BUYER CYCLE]

`lib/features/buyer_home/` is the first buyer-facing screen. It implements the full 3-layer clean architecture:

```
buyer_home/
  data/
    data_source/  home_remote_data_source + impl (mock data, replace with real API)
    repositories/ home_repository_impl
  domain/
    entity/       HomeEntity, BannerEntity, CategoryEntity, ProductEntity
    repositories/ HomeRepository (abstract)
    use_cases/    GetHomeUseCase, AddToCartUseCase, ToggleFavoriteUseCase
  presentation/
    manager/
      home_bloc/        HomeBloc (BaseBloc<HomeEntity>) — loads all home data
      banner_cubit/     BannerCubit (GenericBloc<BannerState>) — auto-scroll timer (4s), pauses on swipe, resumes after 3s
      add_to_cart_cubit/ AddToCartCubit (GenericBloc<Map<String,CartButtonState>>) — per-product idle/loading/added
      router/           buyerHomeRoute → BuyerHomeRoute
    pages/buyer_home_page/  BuyerHomePage, controller, imports barrel
    widgets/
      home_header_widget.dart       — teal gradient header with greeting + bell
      search_bar_widget.dart        — floating white card (read-only, navigates on tap)
      featured_banner_widget.dart   — PageView banners with auto-scroll, pagination dots
      category_chip_widget.dart     — 80×80 white card with colored icon circle
      product_card_widget.dart      — grid card with image, rating, price, cart button
      deals_section_widget.dart     — horizontal scroll + live countdown timer (Timer.periodic)
      home_shimmer_widget.dart      — full-page shimmer skeleton
      buyer_bottom_nav_widget.dart  — 4-tab custom nav (teal active dot + icon + label)
```

**Route:** `BuyerHomeRoute` — callers (splash, login, buyer_success) navigate to `BuyerHomeRoute()` not `HomeRoute()`.

**DI:** All buyer_home classes manually registered in `di.config.dart` under `// ── Buyer Home` section.

**Cart button states:** `idle → loading → added (2s) → idle`. Managed entirely by `AddToCartCubit`; no `isLoading` in the page state.

**Background pattern:** All buyer pages use Pattern 1 (subtle gradient backdrop) from CLAUDE.md with primary→background gradient (stops 0.0→0.35) + two decorative circles. The home header uses its own full teal gradient (primary→primaryLight) for the app bar strip.

## Catalog & Search Feature [BUYER CYCLE]

`lib/features/catalog/` implements US-B02 (product catalog) and US-B03 (search) with 3-layer clean architecture.

```
catalog/
  data/
    data_source/  CatalogRemoteDataSource + impl (mock, 12 products, filter/sort/paginate)
    repositories/ CatalogRepositoryImpl
  domain/
    entity/       FilterEntity, ProductsPageEntity, SearchResultEntity, CatalogParamsEntity
    repositories/ CatalogRepository (abstract)
    use_cases/    GetProductsUseCase, SearchProductsUseCase, GetSuggestionsUseCase
  presentation/
    manager/
      catalog_bloc/           CatalogBloc (BaseBloc<ProductsPageEntity>) — load/loadMore/refresh/applyFilter/changeSort
      search_bloc/            SearchBloc (BaseBloc<SearchResultEntity>) — 300ms debounce, suggest/search/clear
      filter_cubit/           FilterCubit (GenericBloc<FilterEntity>) — price/rating/brands/inStock/verified
      sort_cubit/             SortCubit (GenericBloc<SortOption>) — wraps SortOption enum
      search_history_cubit/   SearchHistoryCubit (GenericBloc<List<String>>) — persists to SharedPreferences, max 10 items
      router/                 catalogRoute, searchRoute (final AutoRoute, NOT const)
    pages/
      catalog_page/           CatalogPage + controller + widgets_imports barrel
        widgets/              catalog_header_widget.dart (sort/filter toolbar)
      search_page/            SearchPage + controller + imports barrel
        widgets/              search_bar_widget, search_history_widget, search_suggestions_widget, search_results_widget
    widgets/                  (feature-level, reused by both pages)
      product_grid_widget.dart        — 2-col grid, load-more button
      filter_bottom_sheet.dart        — price range slider, rating chips, brand toggles, stock/verified toggles
      sort_bottom_sheet.dart          — radio-style option list
      applied_filters_chips_widget.dart — horizontal scroll chips showing active filters
      catalog_shimmer_widget.dart     — animated shimmer grid skeleton
```

**Reuses from buyer_home:** `ProductEntity` (domain entity), `ProductCardWidget`, `AddToCartCubit` (new instance per page).

**Routes:** `CatalogRoute` (optional `categoryId`, `categoryTitle` params), `SearchRoute`. Both registered in `lib/core/routes/router_imports.gr.dart` as `_i33` / `_i34`. Added to `AppRouter.routes` as single entries (not spread lists).

**DI:** All catalog classes manually registered in `di.config.dart` under `// ── Catalog` section.

**SortOption enum:** `lib/core/enums/sort_option.dart` — `relevant, priceLow, priceHigh, newest, rating`. Has `.label` (Arabic) and `.apiValue` string getters.

**Search flow:** idle → (typing 300ms debounce) → suggesting (chips) → (submit/tap suggestion) → results or empty. `SearchHistoryCubit` persists queries; max 10, newest first. Cleared per-item or all at once.

**Filter bottom sheet:** `FilterBottomSheet.show(context, initialFilter, onApply)` — StatefulWidget, owns local `_filter` state, calls `onApply` only on confirm button. Never mutates CatalogBloc directly; caller's `onApply` drives `FilterCubit` + `CatalogBloc.applyFilter`.

**Background pattern:** Both CatalogPage and SearchPage use Pattern 1 (subtle gradient backdrop) — primary→background stops 0.0→0.35 + two decorative circles.

**Timer disposal:** `BannerCubit.close()` cancels both `_autoScrollTimer` and `_resumeTimer`. `DealsSectionWidget` is a `StatefulWidget` that cancels its `Timer.periodic` in `dispose()` — this is the only StatefulWidget allowed for timer ownership; banner state itself is in `BannerCubit`.