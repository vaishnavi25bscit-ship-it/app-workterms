import 'package:flutter/material.dart';

/// A high-level grouping of employment terms shown on cards and filters.
class GlossaryCategory {
  const GlossaryCategory({
    required this.id,
    required this.name,
    required this.shortName,
    required this.description,
    required this.icon,
    required this.accent,
  });

  final String id;
  final String name;
  final String shortName;
  final String description;
  final IconData icon;
  final Color accent;
}

/// A single plain-language glossary entry.
class GlossaryTerm {
  const GlossaryTerm({
    required this.id,
    required this.term,
    required this.categoryId,
    required this.simpleExplanation,
    required this.definition,
    required this.example,
    this.importance = '',
    this.keyPoints = const <String>[],
    this.relatedTerms = const <String>[],
    this.tags = const <String>[],
    this.featured = false,
  });

  final String id;
  final String term;
  final String categoryId;

  /// A one-line explanation written in everyday language.
  final String simpleExplanation;

  /// The fuller meaning of the term as it is used in employment documents.
  final String definition;

  /// A practical, workplace-style example.
  final String example;

  /// Why this term matters to an employee or job seeker.
  final String importance;

  final List<String> keyPoints;
  final List<String> relatedTerms;
  final List<String> tags;
  final bool featured;

  String get importanceNote {
    if (importance.trim().isNotEmpty) return importance.trim();
    return 'Understanding "$term" helps you read your offer or workplace policy '
        'with confidence and ask the right questions before you agree.';
  }

  String get searchText =>
      '$term $simpleExplanation $definition $example $importance ${tags.join(' ')}'
          .toLowerCase();
}

/// A learning page shown after the glossary has been explored.
class GuideTopic {
  const GuideTopic({
    required this.id,
    required this.title,
    required this.category,
    required this.summary,
    required this.icon,
    required this.points,
    required this.example,
    this.isRight = true,
  });

  final String id;
  final String title;
  final String category;
  final String summary;
  final IconData icon;
  final List<String> points;
  final String example;
  final bool isRight;
}
