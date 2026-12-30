import 'package:workterms/data/content/category_data.dart';
import 'package:workterms/data/models/glossary_term.dart';
import 'package:workterms/data/content/terms/contracts_terms.dart';
import 'package:workterms/data/content/terms/policies_terms.dart';
import 'package:workterms/data/content/terms/rights_terms.dart';
import 'package:workterms/data/content/terms/salary_terms.dart';
import 'package:workterms/data/content/terms/termination_terms.dart';

/// Every glossary entry bundled with the app, grouped by category file.
final List<GlossaryTerm> kGlossaryTerms = <GlossaryTerm>[
  ...kContractTerms,
  ...kSalaryTerms,
  ...kRightsTerms,
  ...kPolicyTerms,
  ...kTerminationTerms,
];

final Map<String, GlossaryTerm> _termsById = <String, GlossaryTerm>{
  for (final GlossaryTerm term in kGlossaryTerms) term.id: term,
};

final Map<String, GlossaryCategory> _categoriesById = <String, GlossaryCategory>{
  for (final GlossaryCategory category in kCategories) category.id: category,
};

GlossaryTerm? termById(String id) => _termsById[id];

GlossaryCategory categoryById(String id) =>
    _categoriesById[id] ?? kCategories.first;

List<GlossaryTerm> termsInCategory(String categoryId) =>
    kGlossaryTerms.where((GlossaryTerm t) => t.categoryId == categoryId).toList()
      ..sort((GlossaryTerm a, GlossaryTerm b) => a.term.compareTo(b.term));

List<GlossaryTerm> relatedTermsFor(GlossaryTerm term) {
  final List<GlossaryTerm> related = <GlossaryTerm>[];
  for (final String id in term.relatedTerms) {
    final GlossaryTerm? match = _termsById[id];
    if (match != null && match.id != term.id) related.add(match);
  }
  return related;
}

/// Curated featured terms shown on the home dashboard.
List<GlossaryTerm> featuredGlossaryTerms({int limit = 8}) {
  final List<GlossaryTerm> featured = kGlossaryTerms
      .where((GlossaryTerm term) => term.featured)
      .toList(growable: false)
    ..sort((GlossaryTerm a, GlossaryTerm b) => a.term.compareTo(b.term));
  return featured.take(limit).toList(growable: false);
}

/// A deterministic featured term so the daily pick is stable for the day.
GlossaryTerm termOfTheDay([DateTime? date]) {
  final DateTime day = date ?? DateTime.now();
  final List<GlossaryTerm> pool = kGlossaryTerms
      .where((GlossaryTerm term) => term.featured)
      .toList(growable: false);
  final int dayOfYear = day.difference(DateTime(day.year)).inDays;
  return pool[dayOfYear % pool.length];
}

String _normalize(String input) =>
    input.toLowerCase().replaceAll(RegExp(r'[^a-z0-9\s]'), ' ').replaceAll(RegExp(r'\s+'), ' ').trim();

/// Ranks glossary matches by relevance: exact title, prefix, title keyword,
/// tags, simple explanation, then full definition.
List<GlossaryTerm> searchGlossary(String rawQuery, {int? limit}) {
  final String query = _normalize(rawQuery);
  if (query.isEmpty) return const <GlossaryTerm>[];
  final List<String> tokens = query.split(' ').where((String t) => t.isNotEmpty).toList();

  final List<MapEntry<GlossaryTerm, int>> scored = <MapEntry<GlossaryTerm, int>>[];
  for (final GlossaryTerm term in kGlossaryTerms) {
    final String title = _normalize(term.term);
    final String tagText = _normalize(term.tags.join(' '));
    final String simple = _normalize(term.simpleExplanation);
    final String body = _normalize('${term.definition} ${term.example}');
    final String haystack = '$title $tagText $simple $body';

    bool allTokensMatch = true;
    int score = 0;
    for (final String token in tokens) {
      if (!haystack.contains(token)) {
        allTokensMatch = false;
        break;
      }
      if (title == token) {
        score += 70;
      } else if (title.startsWith(token)) {
        score += 45;
      } else if (title.split(' ').any((String word) => word.startsWith(token))) {
        score += 34;
      } else if (RegExp('\\b${RegExp.escape(token)}').hasMatch(title)) {
        score += 26;
      } else if (tagText.contains(token)) {
        score += 16;
      } else if (simple.contains(token)) {
        score += 9;
      } else if (body.contains(token)) {
        score += 4;
      }
    }
    if (!allTokensMatch) continue;

    if (title == query) {
      score += 100;
    } else if (title.startsWith(query)) {
      score += 55;
    } else if (title.contains(query)) {
      score += 35;
    }
    scored.add(MapEntry<GlossaryTerm, int>(term, score));
  }

  scored.sort((MapEntry<GlossaryTerm, int> a, MapEntry<GlossaryTerm, int> b) {
    final int byScore = b.value.compareTo(a.value);
    return byScore != 0 ? byScore : a.key.term.compareTo(b.key.term);
  });

  final List<GlossaryTerm> results =
      scored.map((MapEntry<GlossaryTerm, int> entry) => entry.key).toList();
  if (limit != null && results.length > limit) return results.sublist(0, limit);
  return results;
}

/// Keyword suggestions shown while the learner types in the search field.
List<String> searchSuggestions(String rawQuery, {int limit = 6}) {
  final String query = _normalize(rawQuery);
  if (query.isEmpty) return const <String>[];
  final List<MapEntry<String, int>> scored = <MapEntry<String, int>>[];
  for (final GlossaryTerm term in kGlossaryTerms) {
    final String title = _normalize(term.term);
    final String tagText = _normalize(term.tags.join(' '));
    int score = 0;
    if (title == query) {
      score = 100;
    } else if (title.startsWith(query)) {
      score = 80;
    } else if (title.split(' ').any((String word) => word.startsWith(query))) {
      score = 62;
    } else if (title.contains(query)) {
      score = 48;
    } else if (tagText.contains(query)) {
      score = 30;
    } else if (_normalize(term.simpleExplanation).contains(query)) {
      score = 12;
    }
    if (score > 0) scored.add(MapEntry<String, int>(term.term, score));
  }
  scored.sort((MapEntry<String, int> a, MapEntry<String, int> b) {
    final int byScore = b.value.compareTo(a.value);
    return byScore != 0 ? byScore : a.key.compareTo(b.key);
  });
  return scored.take(limit).map((MapEntry<String, int> e) => e.key).toList();
}

int get totalGlossaryCount => kGlossaryTerms.length;

int categoryTermCount(String categoryId) =>
    kGlossaryTerms.where((GlossaryTerm t) => t.categoryId == categoryId).length;
