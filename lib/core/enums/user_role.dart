/// The role a user selects during onboarding.
/// Kept in core so both the onboarding and auth features can reference it
/// without creating a cross-feature import.
enum UserRole { buyer, seller }
