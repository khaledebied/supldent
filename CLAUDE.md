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
- use GENERIC CUBIT for simple UI state that doesn't require the full loading/success/failure lifecycle. This helps keep the state management consistent across the codebase and makes it easier for other developers to understand which state management approach is being used in each feature.
- Dont add logic in the bloc/cubit file, instead create a controller file for each page in the page directory and add the logic there, this separation of concerns helps keep the code organized and maintainable.
- all logic and parameters related to the page should be in the controller file, while the page.dart file should only contain the UI code for the page. This separation of concerns helps keep the code organized and maintainable.

### HTTP & error handling

All HTTP goes through action singletons (`Get`, `Post`, `Put`, `Patch`, `Delete` in `lib/core/http/dio_helper/actions/`). Each returns `MyResult<Response>` — a Freezed union of `isSuccess` / `isError`. **This project uses `MyResult<T>` instead of `Either<L,R>`; never introduce Either.**

Error types are in `lib/core/errors/` (`BadRequestError`, `UnauthorizedError`, `ForbiddenError`, `NotFoundError`, `ConflictError`, `TimeoutError`, `CancelError`, `ConnectionError`, `FormatError`, `CustomError`, `UnknownError`). Map Dio status codes to these in `handle_errors.dart`; do not throw raw exceptions from the HTTP layer.

### Dependency injection

Annotate with `@injectable`, `@singleton`, or `@lazySingleton`. After any annotation change, run `build_runner` — it regenerates `lib/core/helpers/di.config.dart`. Retrieve instances via `getIt<T>()`.

### Routing

Annotate page classes with `@RoutePage()`. Declare routes in the nearest `router.dart` for that feature (`presentation/manager/router/router.dart`), then reference it in `lib/core/routes/router.dart`. Run `build_runner` to regenerate `*.gr.dart`. Never push routes with raw `Navigator.push` — always use the generated typed routes.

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
- `AppButton` / `LoadingButton` — buttons
- `CachedImage` — network image with cache
- `SvgIconWrapper` — SVG rendering
- `CustomExceptionPage` — error screen
- `CustomOtpWidget` — OTP input
- `DefaultAppBar` — standard app bar
- `AuthScaffoldWidget` — auth screen scaffold
- Bottom sheet helpers in `core/widgets/bottom_sheet_views/`
- Shimmer skeletons in `core/widgets/shimmers/`
- add bottom sheet for ( success, error, warning) in `core/widgets/bottom_sheet_views/` and use it instead of the snack bar for better UX make it more consistent and visually appealing.
- add shimmer skeletons for loading states in `core/widgets/shimmers/` and use them across the app to indicate loading content, this provides a better user experience by giving visual feedback while data is being fetched.
- add a custom exception page in `core/widgets/custom_exception_page.dart` and use it to display error states in the app, this helps maintain a consistent look and feel for error handling and provides a better user experience when something goes wrong.
- add an DYNAMIC empty page widget in `core/widgets/empty_page.dart` and use it to display empty states in the app, this helps maintain a consistent look and feel for empty state handling and provides a better user experience when there is no data to display.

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

## design styles
- I want to make primary color #963eeb 
- onboarding and role selection screen link : https://i.pinimg.com/736x/df/1f/cf/df1fcf09c9d44122cebdbc99cf1521e8.jpg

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