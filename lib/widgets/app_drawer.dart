import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class AppDrawer extends StatelessWidget {
  final String currentRoute;

  const AppDrawer({
    super.key,
    required this.currentRoute,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: BoxDecoration(
              color: colorScheme.primary,
            ),
            currentAccountPicture: CircleAvatar(
              backgroundColor: colorScheme.onPrimary,
              child: Text(
                '071',
                style: TextStyle(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
            accountName: Text(
              l10n.text('studentName'),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            accountEmail: Text(l10n.text('nimIdentity')),
          ),
          ListTile(
            leading: const Icon(Icons.grid_view_rounded),
            title: Text(l10n.text('navHome')),
            selected: currentRoute == '/home',
            onTap: () {
              Navigator.pop(context);
              if (currentRoute != '/home') {
                Navigator.pushReplacementNamed(context, '/home');
              }
            },
          ),
          ListTile(
            leading: const Icon(Icons.add_box_outlined),
            title: Text(l10n.text('navAdd')),
            selected: currentRoute == '/add',
            onTap: () {
              Navigator.pop(context);
              if (currentRoute != '/add') {
                Navigator.pushNamed(context, '/add');
              }
            },
          ),
          ListTile(
            leading: const Icon(Icons.bar_chart_rounded),
            title: Text(l10n.text('navStats')),
            selected: currentRoute == '/stats',
            onTap: () {
              Navigator.pop(context);
              if (currentRoute != '/stats') {
                Navigator.pushReplacementNamed(context, '/stats');
              }
            },
          ),
          const Spacer(),
          const Divider(),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              l10n.text('packetTitle'),
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
