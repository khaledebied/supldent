class FaqDomain {
  final String question;
  final String answer;
  bool selected;

  FaqDomain({
    required this.question,
    required this.answer,
    this.selected = false,
  });
}
