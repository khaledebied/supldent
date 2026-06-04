class OnboardingState {
  final int currentPage;
  final bool completed;

  const OnboardingState({
    required this.currentPage,
    required this.completed,
  });

  OnboardingState copyWith({int? currentPage, bool? completed}) {
    return OnboardingState(
      currentPage: currentPage ?? this.currentPage,
      completed: completed ?? this.completed,
    );
  }
}
