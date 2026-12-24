import 'package:material_ui/material_ui.dart';

import '../data/rentora_data.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/house_plug_icon.dart';
import '../widgets/responsive_container.dart';
import 'home_screen.dart';
import 'profile_screen.dart';
import 'quiz_screen.dart';
import 'saved_screen.dart';
import 'topics_screen.dart';

/// Top-level navigation shell hosting Home, Topics, Bookmarks, Quiz, and Profile tabs.
///
/// Adapts between a bottom [NavigationBar] on phones and a side [NavigationRail]
/// on tablets and wide landscape screens.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key, required this.appState});

  final AppState appState;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _selectedIndex = 0;

  void _showAboutDialog(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: Icon(Icons.balance_rounded, color: colors.primary, size: 28),
        title: const Text('About Rentora - Legal Awareness'),
        content: const SingleChildScrollView(
          child: Text(kLegalDisclaimer),
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final brightness = theme.brightness;
    final isDark = brightness == Brightness.dark;
    final useRail = ResponsiveBreakpoints.useNavigationRail(context);

    final tabContent = ResponsiveContent(
      child: IndexedStack(
        index: _selectedIndex,
        children: [
          HomeScreen(appState: widget.appState),
          TopicsScreen(appState: widget.appState),
          SavedScreen(appState: widget.appState),
          QuizScreen(appState: widget.appState),
          ProfileScreen(appState: widget.appState),
        ],
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: colors.primary,
                borderRadius: BorderRadius.circular(AppTokens.radiusSm),
              ),
              child: Icon(
                Icons.balance_rounded,
                size: 20,
                color: colors.onPrimary,
              ),
            ),
            const SizedBox(width: AppTokens.spaceMd),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Rentora',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium,
                  ),
                  Text(
                    'Legal Awareness',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: colors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(
              isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
            ),
            tooltip: isDark ? 'Switch to light theme' : 'Switch to dark theme',
            onPressed: () => widget.appState.toggleTheme(brightness),
          ),
          IconButton(
            icon: const Icon(Icons.info_outline_rounded),
            tooltip: 'Legal disclaimer & options',
            onPressed: () => _showAboutDialog(context),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        bottom: !useRail,
        child: useRail
            ? Row(
                children: [
                  LayoutBuilder(
                    builder: (context, constraints) {
                      return SingleChildScrollView(
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minHeight: constraints.maxHeight,
                          ),
                          child: IntrinsicHeight(
                            child: NavigationRail(
                              selectedIndex: _selectedIndex,
                              labelType: NavigationRailLabelType.all,
                              onDestinationSelected: (index) =>
                                  setState(() => _selectedIndex = index),
                              destinations: const [
                                NavigationRailDestination(
                                  icon: HousePlugIcon(filled: false),
                                  selectedIcon: HousePlugIcon(filled: true),
                                  label: Text('Home'),
                                ),
                                NavigationRailDestination(
                                  icon: Icon(Icons.menu_book_outlined),
                                  selectedIcon: Icon(Icons.menu_book_rounded),
                                  label: Text('Topics'),
                                ),
                                NavigationRailDestination(
                                  icon: Icon(Icons.bookmark_outline_rounded),
                                  selectedIcon: Icon(Icons.bookmark_rounded),
                                  label: Text('Bookmarks'),
                                ),
                                NavigationRailDestination(
                                  icon: Icon(Icons.quiz_outlined),
                                  selectedIcon: Icon(Icons.quiz_rounded),
                                  label: Text('Quiz'),
                                ),
                                NavigationRailDestination(
                                  icon: Icon(Icons.person_outline_rounded),
                                  selectedIcon: Icon(Icons.person_rounded),
                                  label: Text('Profile'),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  VerticalDivider(width: 1, color: colors.outlineVariant),
                  Expanded(child: tabContent),
                ],
              )
            : tabContent,
      ),
      bottomNavigationBar: useRail
          ? null
          : DecoratedBox(
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: colors.outlineVariant),
                ),
              ),
              child: NavigationBar(
                selectedIndex: _selectedIndex,
                onDestinationSelected: (index) =>
                    setState(() => _selectedIndex = index),
                destinations: const [
                  NavigationDestination(
                    icon: HousePlugIcon(filled: false),
                    selectedIcon: HousePlugIcon(filled: true),
                    label: 'Home',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.menu_book_outlined),
                    selectedIcon: Icon(Icons.menu_book_rounded),
                    label: 'Topics',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.bookmark_outline_rounded),
                    selectedIcon: Icon(Icons.bookmark_rounded),
                    label: 'Bookmarks',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.quiz_outlined),
                    selectedIcon: Icon(Icons.quiz_rounded),
                    label: 'Quiz',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.person_outline_rounded),
                    selectedIcon: Icon(Icons.person_rounded),
                    label: 'Profile',
                  ),
                ],
              ),
            ),
    );
  }
}
