# MONEYMOON Flutter Project

## Getting Started

# the last changes in Base
- allow multi flavors in one project to determine app name,logo and app id
- replace Either with Result
- add shimmer widgets
- add app bottom sheets
- add app buttons
- add app text spans
- Translation auto generate

# Notes for Developers
- Widgets should be stateless as possible and start with noun and end with keyword widget
- create domain models if needed only
- use factory constructors when needed
- use when in multi conditions
- please separate  package in helper and make it easy to be replaced when needed
- use isNullEmptyOrWhitespace to check if string is null or empty or whitespace
- use isNullOrEmpty to check if list is null or empty
- use SvgIconWrapper to call svg icons
- use AppSnackBar to show snack bar or toast
- use file service to handle files
- use permission service to handle permissions
- use share service to share data like (open link, call number, send email, share text, share file)
- use AppLoaderWidget to show loader using it's factory constructor
- use EncryptionService to encrypt and decrypt data


# Notes for create new feature
- use this command line to create fast new feature :
"cd lib/features" then use "mason make moonymoon_feature" the compiler will ask you the name of the feature and creating it 


# Localizations
- to generate localizations run this command "dart run intl_utils:generate"

# To Build Release Version
- dart run lib/env/env_specific_handlers/dev_handler.dart
- flutter build apk --release --no-tree-shake-icons --dart-define-from-file=.run/json/dev.json  --flavor dev