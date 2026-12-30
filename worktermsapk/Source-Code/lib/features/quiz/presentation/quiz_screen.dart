import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:workterms/app/routing/app_routes.dart';
import 'package:workterms/core/theme/app_colors.dart';
import 'package:workterms/core/widgets/app_buttons.dart';
import 'package:workterms/data/models/quiz_question.dart';
import 'package:workterms/data/content/quiz_data.dart';
import 'package:workterms/state/learning_controller.dart';
import 'package:workterms/features/quiz/presentation/quiz_result_screen.dart';

/// Twenty-question knowledge check with instant feedback and score tracking.
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final List<QuizQuestion> _questions = kQuizQuestions;
  final Map<int, int> _answers = <int, int>{};

  int _index = 0;
  int? _selected;
  bool _answered = false;
  bool _submitting = false;

  QuizQuestion get _question => _questions[_index];
  int get _correctCount => _answers.entries
      .where((MapEntry<int, int> e) => e.value == _questions[e.key].correctIndex)
      .length;

  void _selectOption(int optionIndex) {
    if (_answered) return;
    setState(() {
      _selected = optionIndex;
      _answered = true;
      _answers[_index] = optionIndex;
    });
  }

  Future<void> _next() async {
    if (!_answered) return;
    if (_index < _questions.length - 1) {
      setState(() {
        _index++;
        _selected = null;
        _answered = false;
      });
      return;
    }

    if (_submitting) return;
    setState(() => _submitting = true);
    final int correct = _correctCount;
    final bool newBest = await context.read<LearningController>().recordQuizResult(
          correct,
          _questions.length,
        );
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => QuizResultScreen(
          score: correct,
          total: _questions.length,
          answers: Map<int, int>.of(_answers),
          isNewBest: newBest,
        ),
      ),
    );
  }

  Future<void> _confirmExit() async {
    if (_answers.isEmpty) {
      Navigator.of(context).pop();
      return;
    }
    final bool? leave = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text('Leave the quiz?'),
        content: const Text(
          'Your progress in this attempt will not be saved. You can start a fresh quiz anytime.',
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Keep going'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Leave quiz'),
          ),
        ],
      ),
    );
    if (leave == true && mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final AppPalette p = context.palette;
    final double progress = (_index + 1) / _questions.length;
    final bool isCorrect = _selected == _question.correctIndex;

    return PopScope(
      canPop: _answers.isEmpty,
      onPopInvokedWithResult: (bool didPop, Object? result) {
        if (didPop) return;
        _confirmExit();
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            tooltip: 'Close quiz',
            onPressed: _confirmExit,
            icon: const Icon(Icons.close_rounded),
          ),
          title: const Text('Knowledge Check'),
          actions: <Widget>[
            Padding(
              padding: const EdgeInsets.only(right: 18),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                  decoration: BoxDecoration(
                    color: p.goldSoft,
                    borderRadius: BorderRadius.circular(100),
                    border: Border.all(color: p.gold.withValues(alpha: 0.3)),
                  ),
                  child: Text(
                    '$_correctCount/${_answers.length} correct',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? p.gold
                          : p.navy,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Column(
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.fromLTRB(22, 6, 22, 0),
                    child: Column(
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Text(
                              'Question ${_index + 1} of ${_questions.length}',
                              style: Theme.of(context).textTheme.labelLarge,
                            ),
                            const Spacer(),
                            Text(
                              _question.category,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(99),
                          child: TweenAnimationBuilder<double>(
                            tween: Tween<double>(begin: 0, end: progress),
                            duration: const Duration(milliseconds: 420),
                            curve: Curves.easeOutCubic,
                            builder: (BuildContext context, double value, _) {
                              return LinearProgressIndicator(
                                value: value,
                                minHeight: 7,
                                backgroundColor: p.surfaceAlt,
                                valueColor: const AlwaysStoppedAnimation<Color>(
                                  AppColors.gold,
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(22, 22, 22, 28),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 320),
                        transitionBuilder: (Widget child, Animation<double> anim) {
                          return FadeTransition(
                            opacity: anim,
                            child: SlideTransition(
                              position: Tween<Offset>(
                                begin: const Offset(0.04, 0),
                                end: Offset.zero,
                              ).animate(anim),
                              child: child,
                            ),
                          );
                        },
                        child: Column(
                          key: ValueKey<int>(_index),
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 11,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: p.goldSoft,
                                borderRadius: BorderRadius.circular(100),
                              ),
                              child: Text(
                                'QUESTION ${_index + 1}',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1,
                                  color: p.gold,
                                ),
                              ),
                            ),
                            const SizedBox(height: 14),
                            Text(
                              _question.question,
                              style: Theme.of(context).textTheme.headlineMedium,
                            ),
                            const SizedBox(height: 20),
                            for (int i = 0; i < _question.options.length; i++) ...<Widget>[
                              _OptionCard(
                                letter: String.fromCharCode(65 + i),
                                text: _question.options[i],
                                state: _optionState(i),
                                onTap: _answered ? null : () => _selectOption(i),
                              ),
                              if (i != _question.options.length - 1)
                                const SizedBox(height: 11),
                            ],
                            if (_answered) ...<Widget>[
                              const SizedBox(height: 18),
                              _FeedbackCard(
                                isCorrect: isCorrect,
                                explanation: _question.explanation,
                                termId: _question.termId,
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(22, 4, 22, 16),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 240),
                      child: _answered
                          ? GoldButton(
                              key: ValueKey<int>(_index),
                              label: _index == _questions.length - 1
                                  ? 'See My Results'
                                  : 'Next Question',
                              onPressed: _submitting ? null : _next,
                              loading: _submitting,
                              trailingArrow: !_submitting,
                            )
                          : Container(
                              key: const ValueKey<String>('hint'),
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 16,
                              ),
                              decoration: BoxDecoration(
                                color: p.surface,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: p.border),
                              ),
                              child: Row(
                                children: <Widget>[
                                  Icon(Icons.touch_app_rounded,
                                      size: 18, color: p.gold),
                                  const SizedBox(width: 9),
                                  Expanded(
                                    child: Text(
                                      'Choose the best answer to see instant feedback.',
                                      style: Theme.of(context).textTheme.bodySmall,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  _OptionState _optionState(int index) {
    if (!_answered) {
      return _selected == index ? _OptionState.selected : _OptionState.idle;
    }
    if (index == _question.correctIndex) return _OptionState.correct;
    if (index == _selected) return _OptionState.wrong;
    return _OptionState.dimmed;
  }
}

enum _OptionState { idle, selected, correct, wrong, dimmed }

class _OptionCard extends StatelessWidget {
  const _OptionCard({
    required this.letter,
    required this.text,
    required this.state,
    required this.onTap,
  });

  final String letter;
  final String text;
  final _OptionState state;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final AppPalette p = context.palette;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    Color border = p.border;
    Color background = p.surface;
    Color badgeBg = p.surfaceAlt;
    Color badgeFg = p.textSecondary;
    Color textColor = p.textPrimary;
    IconData? trailing;
    Color? trailingColor;

    switch (state) {
      case _OptionState.idle:
        break;
      case _OptionState.selected:
        border = p.gold;
        background = p.goldSoft;
        break;
      case _OptionState.correct:
        border = p.success;
        background = p.successSoft;
        badgeBg = p.success;
        badgeFg = Colors.white;
        trailing = Icons.check_circle_rounded;
        trailingColor = p.success;
        break;
      case _OptionState.wrong:
        border = p.danger;
        background = p.dangerSoft;
        badgeBg = p.danger;
        badgeFg = Colors.white;
        trailing = Icons.cancel_rounded;
        trailingColor = p.danger;
        break;
      case _OptionState.dimmed:
        if (isDark) {
          background = p.surface.withValues(alpha: 0.55);
        } else {
          background = p.surface.withValues(alpha: 0.7);
        }
        textColor = p.textMuted;
        break;
    }

    return Semantics(
      button: true,
      selected: state == _OptionState.selected,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: border, width: state == _OptionState.idle ? 1 : 1.6),
          boxShadow: state == _OptionState.idle
              ? <BoxShadow>[
                  BoxShadow(
                    color: p.shadow,
                    blurRadius: 14,
                    offset: const Offset(0, 5),
                  ),
                ]
              : null,
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(18),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              child: Row(
                children: <Widget>[
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    width: 34,
                    height: 34,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: badgeBg,
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Text(
                      letter,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: badgeFg,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      text,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 13.2,
                        height: 1.5,
                        fontWeight: FontWeight.w500,
                        color: textColor,
                      ),
                    ),
                  ),
                  if (trailing != null) ...<Widget>[
                    const SizedBox(width: 8),
                    Icon(trailing, color: trailingColor, size: 21),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FeedbackCard extends StatelessWidget {
  const _FeedbackCard({
    required this.isCorrect,
    required this.explanation,
    this.termId,
  });

  final bool isCorrect;
  final String explanation;
  final String? termId;

  @override
  Widget build(BuildContext context) {
    final AppPalette p = context.palette;
    final Color accent = isCorrect ? p.success : p.warning;
    final Color bg = isCorrect ? p.successSoft : p.warningSoft;

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: const Duration(milliseconds: 360),
      curve: Curves.easeOutCubic,
      builder: (BuildContext context, double t, Widget? child) {
        return Opacity(
          opacity: t,
          child: Transform.translate(offset: Offset(0, 12 * (1 - t)), child: child),
        );
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: accent.withValues(alpha: 0.32)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Icon(
                  isCorrect
                      ? Icons.celebration_rounded
                      : Icons.lightbulb_rounded,
                  size: 19,
                  color: accent,
                ),
                const SizedBox(width: 8),
                Text(
                  isCorrect ? 'Correct!' : 'Not quite — here is why',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: accent,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              explanation,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 13,
                height: 1.6,
                color: p.textPrimary,
              ),
            ),
            if (termId != null) ...<Widget>[
              const SizedBox(height: 6),
              TextButton.icon(
                onPressed: () {
                  Navigator.of(context).pushNamed(
                    AppRoutes.term,
                    arguments: termId,
                  );
                },
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                  minimumSize: const Size(0, 32),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  foregroundColor: accent,
                ),
                icon: const Icon(Icons.menu_book_rounded, size: 15),
                label: const Text('Review this term'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
