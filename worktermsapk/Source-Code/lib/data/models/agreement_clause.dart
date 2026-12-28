import 'package:flutter/material.dart';

/// A practical lesson on one important work-agreement clause.
class AgreementClause {
  const AgreementClause({
    required this.id,
    required this.title,
    required this.termId,
    required this.simpleMeaning,
    required this.example,
    required this.keyPoints,
    required this.watchOut,
    required this.icon,
  });

  final String id;
  final String title;

  /// Links the lesson to a glossary entry for further reading.
  final String termId;
  final String simpleMeaning;
  final String example;
  final List<String> keyPoints;
  final String watchOut;
  final IconData icon;
}
