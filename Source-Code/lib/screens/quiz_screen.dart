import 'package:material_ui/material_ui.dart';

import '../data/rentora_data.dart';
import '../models/legal_topic.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';

enum _QuizPhase { overview, active, summary }

/// Interactive tenant legal-awareness quiz with instant explanations and score tracking.
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key, required this.appState});

  final AppState appState;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final ScrollController _scrollController = ScrollController();
  _QuizPhase _phase = _QuizPhase.overview;
  LegalCategory? _categoryFilter;
  List<QuizQuestion> _activeQuestions = kRentoraQuizQuestions;
  int _currentIndex = 0;
  int? _selectedOption;
  int _score = 0;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _resetScroll() {
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
  }

  void _startQuiz() {
    final questions = _categoryFilter == null
        ? kRentoraQuizQuestions
        : kRentoraQuizQuestions
            .where((q) => q.category == _categoryFilter)
            .toList(growable: false);

    setState(() {
      _activeQuestions = questions;
      _currentIndex = 0;
      _selectedOption = null;
      _score = 0;
      _phase = _QuizPhase.active;
    });
    _resetScroll();
  }

  void _selectOption(int index) {
    if (_selectedOption != null) {
      return;
    }
    final currentQuestion = _activeQuestions[_currentIndex];
    setState(() {
      _selectedOption = index;
      if (index == currentQuestion.correctIndex) {
        _score += 1;
      }
    });
  }

  Future<void> _advanceQuiz() async {
    if (_currentIndex + 1 < _activeQuestions.length) {
      setState(() {
        _currentIndex += 1;
        _selectedOption = null;
      });
      _resetScroll();
      return;
    }
    await widget.appState.recordQuizResult(_score);
    if (!mounted) {
      return;
    }
    setState(() {
      _phase = _QuizPhase.summary;
    });
    _resetScroll();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.appState,
      builder: (context, _) {
        return switch (_phase) {
          _QuizPhase.overview => _buildOverview(context),
          _QuizPhase.active => _buildActiveQuestion(context),
          _QuizPhase.summary => _buildSummary(context),
        };
      },
    );
  }

  Widget _buildOverview(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final availableCount = _categoryFilter == null
        ? kRentoraQuizQuestions.length
        : kRentoraQuizQuestions
            .where((q) => q.category == _categoryFilter)
            .length;

    return ListView(
      controller: _scrollController,
      padding: const EdgeInsets.fromLTRB(
        AppTokens.spaceLg,
        AppTokens.spaceLg,
        AppTokens.spaceLg,
        AppTokens.spaceXl,
      ),
      children: [
        Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppTheme.brandBlueDark, AppTheme.brandBlue],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(AppTokens.radiusLg),
          ),
          padding: const EdgeInsets.all(AppTokens.spaceLg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                    ),
                    child: const Icon(
                      Icons.quiz_rounded,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: AppTokens.spaceMd),
                  Expanded(
                    child: Text(
                      'Test Key Tenant Concepts',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppTokens.spaceSm),
              Text(
                'Practice real-world rental scenarios and review plain-English explanations after every answer.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.white.withValues(alpha: 0.9),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppTokens.spaceMd),
        Row(
          children: [
            Expanded(
              child: _StatCard(
                label: 'Best Score',
                value:
                    '${widget.appState.bestQuizScore}/${kRentoraQuizQuestions.length}',
                icon: Icons.emoji_events_rounded,
              ),
            ),
            const SizedBox(width: AppTokens.spaceMd),
            Expanded(
              child: _StatCard(
                label: 'Attempts',
                value: '${widget.appState.quizAttempts}',
                icon: Icons.repeat_rounded,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppTokens.spaceLg),
        Text('Select Topic Scope', style: theme.textTheme.titleSmall),
        const SizedBox(height: 10),
        Wrap(
          spacing: AppTokens.spaceSm,
          runSpacing: AppTokens.spaceSm,
          children: [
            FilterChip(
              label: Text('All Topics (${kRentoraQuizQuestions.length})'),
              selected: _categoryFilter == null,
              onSelected: (_) => setState(() => _categoryFilter = null),
            ),
            for (final category in LegalCategory.values)
              FilterChip(
                avatar: Icon(
                  category.icon,
                  size: 16,
                  color: _categoryFilter == category
                      ? colors.onPrimaryContainer
                      : colors.primary,
                ),
                label: Text(category.shortLabel),
                selected: _categoryFilter == category,
                onSelected: (selected) => setState(
                  () => _categoryFilter = selected ? category : null,
                ),
              ),
          ],
        ),
        const SizedBox(height: AppTokens.spaceXl),
        FilledButton.icon(
          onPressed: availableCount > 0 ? _startQuiz : null,
          icon: const Icon(Icons.play_arrow_rounded),
          label: Text(
            'Start Quiz ($availableCount ${availableCount == 1 ? 'Question' : 'Questions'})',
          ),
        ),
      ],
    );
  }

  Widget _buildActiveQuestion(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final question = _activeQuestions[_currentIndex];
    final answered = _selectedOption != null;

    return ListView(
      controller: _scrollController,
      padding: const EdgeInsets.fromLTRB(
        AppTokens.spaceLg,
        AppTokens.spaceLg,
        AppTokens.spaceLg,
        AppTokens.spaceXl,
      ),
      children: [
        Row(
          children: [
            Text(
              'Question ${_currentIndex + 1} of ${_activeQuestions.length}',
              style: theme.textTheme.labelLarge,
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: BorderRadius.circular(AppTokens.radiusPill),
              ),
              child: Text(
                'Score: $_score',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: colors.onPrimaryContainer,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppTokens.spaceSm),
        ClipRRect(
          borderRadius: BorderRadius.circular(AppTokens.radiusPill),
          child: LinearProgressIndicator(
            value: (_currentIndex + 1) / _activeQuestions.length,
            minHeight: 8,
          ),
        ),
        const SizedBox(height: AppTokens.spaceLg),
        Align(
          alignment: Alignment.centerLeft,
          child: Chip(
            avatar: Icon(question.category.icon, size: 16, color: colors.primary),
            label: Text(question.category.label),
            visualDensity: VisualDensity.compact,
          ),
        ),
        const SizedBox(height: 10),
        Text(question.question, style: theme.textTheme.titleMedium),
        const SizedBox(height: AppTokens.spaceLg),
        for (var i = 0; i < question.options.length; i++) ...[
          _OptionTile(
            index: i,
            text: question.options[i],
            answered: answered,
            isSelected: _selectedOption == i,
            isCorrect: i == question.correctIndex,
            onTap: () => _selectOption(i),
          ),
          const SizedBox(height: 10),
        ],
        if (answered) ...[
          const SizedBox(height: 6),
          Card(
            color: _selectedOption == question.correctIndex
                ? Colors.green.withValues(alpha: 0.1)
                : colors.errorContainer.withValues(alpha: 0.45),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        _selectedOption == question.correctIndex
                            ? Icons.check_circle_rounded
                            : Icons.info_rounded,
                        size: 18,
                        color: _selectedOption == question.correctIndex
                            ? Colors.green
                            : colors.error,
                      ),
                      const SizedBox(width: AppTokens.spaceSm),
                      Expanded(
                        child: Text(
                          _selectedOption == question.correctIndex
                              ? 'Correct'
                              : 'Not quite — here is why:',
                          style: theme.textTheme.titleSmall,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(question.explanation, style: theme.textTheme.bodyMedium),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppTokens.spaceLg),
          FilledButton.icon(
            onPressed: _advanceQuiz,
            icon: Icon(
              _currentIndex + 1 < _activeQuestions.length
                  ? Icons.arrow_forward_rounded
                  : Icons.done_all_rounded,
            ),
            label: Text(
              _currentIndex + 1 < _activeQuestions.length
                  ? 'Next Question'
                  : 'See Results',
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildSummary(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final total = _activeQuestions.length;
    final percent = total == 0 ? 0 : ((_score / total) * 100).round();

    return ListView(
      controller: _scrollController,
      padding: const EdgeInsets.fromLTRB(
        AppTokens.spaceLg,
        AppTokens.spaceXl,
        AppTokens.spaceLg,
        AppTokens.spaceXl,
      ),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppTokens.spaceXl),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: colors.primaryContainer,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    percent >= 70
                        ? Icons.workspace_premium_rounded
                        : Icons.school_rounded,
                    size: 40,
                    color: colors.primary,
                  ),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                Text('Quiz Complete', style: theme.textTheme.headlineSmall),
                const SizedBox(height: AppTokens.spaceSm),
                Text(
                  '$_score / $total ($percent%)',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                Row(
                  children: [
                    Expanded(
                      child: _StatCard(
                        label: 'Correct',
                        value: '$_score',
                        icon: Icons.check_circle_rounded,
                      ),
                    ),
                    const SizedBox(width: AppTokens.spaceMd),
                    Expanded(
                      child: _StatCard(
                        label: 'Incorrect',
                        value: '${total - _score}',
                        icon: Icons.cancel_rounded,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppTokens.spaceMd),
                Text(
                  percent >= 80
                      ? 'Strong grasp of tenant rights, notices, and lease protections.'
                      : 'Review the bookmarked lessons and checklists to strengthen any weak areas.',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppTokens.spaceLg),
        FilledButton.icon(
          onPressed: _startQuiz,
          icon: const Icon(Icons.replay_rounded),
          label: const Text('Retake Quiz'),
        ),
        const SizedBox(height: 10),
        OutlinedButton(
          onPressed: () => setState(() => _phase = _QuizPhase.overview),
          child: const Text('Back to Quiz Overview'),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: BorderRadius.circular(AppTokens.radiusSm),
              ),
              child: Icon(icon, color: colors.primary, size: 20),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(value, style: theme.textTheme.titleMedium),
                  Text(
                    label,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.index,
    required this.text,
    required this.answered,
    required this.isSelected,
    required this.isCorrect,
    required this.onTap,
  });

  final int index;
  final String text;
  final bool answered;
  final bool isSelected;
  final bool isCorrect;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    Color? background;
    Color borderColor = colors.outlineVariant;
    IconData? trailingIcon;

    if (answered) {
      if (isCorrect) {
        background = Colors.green.withValues(alpha: 0.1);
        borderColor = Colors.green;
        trailingIcon = Icons.check_circle_rounded;
      } else if (isSelected) {
        background = colors.errorContainer.withValues(alpha: 0.5);
        borderColor = colors.error;
        trailingIcon = Icons.cancel_rounded;
      }
    }

    final letter = String.fromCharCode(65 + index);

    return Card(
      color: background,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTokens.radiusMd),
        side: BorderSide(
          color: borderColor,
          width: isSelected || (isCorrect && answered) ? 1.6 : 1,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: answered ? null : onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              CircleAvatar(
                radius: 14,
                backgroundColor: colors.primaryContainer,
                child: Text(
                  letter,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colors.onPrimaryContainer,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: AppTokens.spaceMd),
              Expanded(child: Text(text, style: theme.textTheme.bodyMedium)),
              if (trailingIcon != null) ...[
                const SizedBox(width: AppTokens.spaceSm),
                Icon(trailingIcon, color: borderColor),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
