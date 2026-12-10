import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../providers/app_controller.dart';
import '../widgets/app_drawer.dart';
import '../widgets/theme_switch_action.dart';

class StatsSettingsScreen extends StatelessWidget {
  final AppController controller;

  const StatsSettingsScreen({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final total = controller.totalCount;
        final borrowed = controller.borrowedCount;
        final returned = controller.returnedCount;
        final borrowedRatio = total == 0 ? 0.0 : borrowed / total;

        return Scaffold(
          appBar: AppBar(
            title: Text(l10n.appBarTitle('statsSettingsTitle')),
            actions: [
              ThemeSwitchAction(controller: controller),
            ],
          ),
          drawer: const AppDrawer(currentRoute: '/stats'),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                l10n.text('statisticsSection'),
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      label: l10n.text('totalLoans'),
                      value: total.toString(),
                      color: colorScheme.secondary,
                      icon: Icons.inventory_2_outlined,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _StatCard(
                      label: l10n.text('borrowedCount'),
                      value: borrowed.toString(),
                      color: colorScheme.primary,
                      icon: Icons.pending_actions_rounded,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _StatCard(
                      label: l10n.text('returnedCount'),
                      value: returned.toString(),
                      color: Colors.green,
                      icon: Icons.check_circle_outline_rounded,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${l10n.text('borrowed')} vs ${l10n.text('returned')}',
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      const SizedBox(height: 10),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: borrowedRatio,
                          minHeight: 12,
                          backgroundColor: Colors.green.withValues(alpha: 0.25),
                          color: colorScheme.primary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '$borrowed ${l10n.text('borrowed')} / $returned ${l10n.text('returned')}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 22),
              Text(
                l10n.text('settingsSection'),
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Card(
                child: Column(
                  children: [
                    SwitchListTile(
                      key: const Key('theme_switch'),
                      secondary: const Icon(Icons.dark_mode_outlined),
                      title: Text(l10n.text('darkMode')),
                      subtitle: Text(l10n.text('darkModeSubtitle')),
                      value: controller.isDarkMode,
                      onChanged: controller.toggleTheme,
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.language_rounded),
                      title: Text(l10n.text('language')),
                      trailing: SegmentedButton<String>(
                        segments: const [
                          ButtonSegment(value: 'id', label: Text('ID')),
                          ButtonSegment(value: 'en', label: Text('EN')),
                        ],
                        selected: {controller.locale.languageCode},
                        onSelectionChanged: (selection) {
                          controller.setLocale(Locale(selection.first));
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              Text(
                l10n.text('profileSection'),
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: colorScheme.primary,
                    foregroundColor: colorScheme.onPrimary,
                    child: const Text(
                      '071',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  title: Text(
                    l10n.text('studentName'),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    '${l10n.text('studentNim')}\n${l10n.text('studentClass')}',
                  ),
                  isThreeLine: true,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;

  const _StatCard({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
        child: Column(
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 6),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ],
        ),
      ),
    );
  }
}
