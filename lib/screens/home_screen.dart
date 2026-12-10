import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../models/lab_loan.dart';
import '../providers/app_controller.dart';
import '../widgets/app_drawer.dart';
import '../widgets/theme_switch_action.dart';

class HomeScreen extends StatefulWidget {
  final AppController controller;

  const HomeScreen({super.key, required this.controller});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool? _returnedFilter;

  Future<void> _handleSyncApi() async {
    final l10n = AppLocalizations.of(context);
    final ok = await widget.controller.refreshFromApi();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(ok ? l10n.text('syncSuccess') : l10n.text('syncFailed')),
      ),
    );
  }

  Future<void> _deleteItem(LabLoan item) async {
    final l10n = AppLocalizations.of(context);
    await widget.controller.deleteLoan(item.id);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.text('loanDeleted'))),
    );
  }

  IconData _iconForEquipment(String name) {
    final lower = name.toLowerCase();
    if (lower.contains('router') || lower.contains('lan')) {
      return Icons.router_rounded;
    }
    if (lower.contains('proyektor') || lower.contains('projector')) {
      return Icons.videocam_rounded;
    }
    if (lower.contains('oscilloscope') || lower.contains('multimeter')) {
      return Icons.speed_rounded;
    }
    return Icons.memory_rounded;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final allLoans = widget.controller.loans;
        final filtered = _returnedFilter == null
            ? allLoans
            : allLoans.where((e) => e.isReturned == _returnedFilter).toList();

        return Scaffold(
          appBar: AppBar(
            title: Text(l10n.appBarTitle('homeTitle')),
            actions: [
              ThemeSwitchAction(controller: widget.controller),
              IconButton(
                tooltip: l10n.text('syncApi'),
                icon: const Icon(Icons.cloud_download_outlined),
                onPressed: widget.controller.isLoading ? null : _handleSyncApi,
              ),
            ],
          ),
          drawer: const AppDrawer(currentRoute: '/home'),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      ChoiceChip(
                        label: Text(
                          '${l10n.text('all')} (${allLoans.length})',
                        ),
                        selected: _returnedFilter == null,
                        onSelected: (_) =>
                            setState(() => _returnedFilter = null),
                      ),
                      const SizedBox(width: 8),
                      ChoiceChip(
                        label: Text(
                          '${l10n.text('borrowed')} (${widget.controller.borrowedCount})',
                        ),
                        selected: _returnedFilter == false,
                        onSelected: (_) =>
                            setState(() => _returnedFilter = false),
                      ),
                      const SizedBox(width: 8),
                      ChoiceChip(
                        label: Text(
                          '${l10n.text('returned')} (${widget.controller.returnedCount})',
                        ),
                        selected: _returnedFilter == true,
                        onSelected: (_) =>
                            setState(() => _returnedFilter = true),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: widget.controller.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : filtered.isEmpty
                        ? Center(
                            child: Padding(
                              padding: const EdgeInsets.all(24),
                              child: Text(
                                l10n.text('emptyList'),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          )
                        : GridView.builder(
                            padding: const EdgeInsets.all(12),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2, // Wajib NIM Ganjil: 2 kolom
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10,
                              childAspectRatio: 0.78,
                            ),
                            itemCount: filtered.length,
                            itemBuilder: (context, index) {
                              final item = filtered[index];
                              final isBorrowed = item.isBorrowed;
                              final statusColor = isBorrowed
                                  ? colorScheme.primary
                                  : Colors.green;

                              return Card(
                                clipBehavior: Clip.antiAlias,
                                child: InkWell(
                                  onTap: () {
                                    Navigator.pushNamed(
                                      context,
                                      '/detail',
                                      arguments: item.id,
                                    );
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.all(10),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            CircleAvatar(
                                              radius: 16,
                                              backgroundColor: colorScheme
                                                  .primaryContainer,
                                              child: Icon(
                                                _iconForEquipment(
                                                    item.equipmentName),
                                                size: 18,
                                                color: colorScheme
                                                    .onPrimaryContainer,
                                              ),
                                            ),
                                            IconButton(
                                              key: Key('delete_item_${item.id}'),
                                              tooltip: l10n.text('delete'),
                                              padding: EdgeInsets.zero,
                                              constraints:
                                                  const BoxConstraints(),
                                              icon: Icon(
                                                Icons.delete_outline_rounded,
                                                size: 20,
                                                color: colorScheme.error,
                                              ),
                                              onPressed: () =>
                                                  _deleteItem(item),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 8),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 3,
                                          ),
                                          decoration: BoxDecoration(
                                            color: statusColor.withValues(
                                                alpha: 0.14),
                                            borderRadius:
                                                BorderRadius.circular(10),
                                          ),
                                          child: Text(
                                            isBorrowed
                                                ? l10n.text('borrowed')
                                                : l10n.text('returned'),
                                            style: TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.bold,
                                              color: statusColor,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          item.equipmentName,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleSmall
                                              ?.copyWith(
                                                fontWeight: FontWeight.bold,
                                              ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          item.borrowerName,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall,
                                        ),
                                        const Spacer(),
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.location_on_outlined,
                                              size: 14,
                                              color: colorScheme.primary,
                                            ),
                                            const SizedBox(width: 4),
                                            Expanded(
                                              child: Text(
                                                item.formattedCoordinates,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .labelSmall,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () => Navigator.pushNamed(context, '/add'),
            icon: const Icon(Icons.add),
            label: Text(l10n.text('navAdd')),
          ),
        );
      },
    );
  }
}
