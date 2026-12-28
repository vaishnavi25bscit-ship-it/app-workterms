/// One multiple-choice question used in the WORKTERMS knowledge check.
class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    required this.category,
    this.termId,
  });

  final String id;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final String category;

  /// Optional glossary entry for further reading.
  final String? termId;
}
