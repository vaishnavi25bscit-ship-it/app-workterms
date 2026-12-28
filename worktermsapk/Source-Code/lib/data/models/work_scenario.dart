/// A practical workplace situation with a multiple-choice decision and feedback.
class WorkScenario {
  const WorkScenario({
    required this.id,
    required this.title,
    required this.category,
    required this.situation,
    required this.question,
    required this.choices,
    required this.bestChoiceIndex,
    required this.explanation,
    required this.relatedTerms,
    this.takeaway = '',
  });

  final String id;
  final String title;
  final String category;
  final String situation;
  final String question;
  final List<String> choices;
  final int bestChoiceIndex;
  final String explanation;
  final List<String> relatedTerms;
  final String takeaway;
}
