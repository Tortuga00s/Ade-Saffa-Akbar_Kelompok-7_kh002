import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../providers/app_controller.dart';
import '../widgets/theme_switch_action.dart';

class DetailLoanScreen extends StatelessWidget {
  final AppController controller;
  final int loanId;

  const DetailLoanScreen({
    super.key,
    required this.controller,
    required this.loanId,
  });

  String _formatDateTime(DateTime dt) {
    final m = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    final hh = dt.hour.toString().padLeft(2, '0');
    final mm = dt.minute.toString().padLeft(2, '0');
    return '$d/$m/${dt.year} $hh:$mm';
  }

  Future<void> _confirmDelete(BuildContext context, AppLocalizations l10n) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.text('deleteConfirmTitle')),
        content: Text(l10n.text('deleteConfirmBody')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.text('cancel')),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.text('delete')),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await controller.deleteLoan(loanId);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.text('loanDeleted'))),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final loan = controller.findById(loanId);
        if (loan == null) {
          return Scaffold(
            appBar: AppBar(
              title: Text(l10n.appBarTitle('detailLoanTitle')),
              actions: [ThemeSwitchAction(controller: controller)],
            ),
            body: Center(child: Text(l10n.text('emptyList'))),
          );
        }

        final isBorrowed = loan.isBorrowed;
        final statusColor = isBorrowed ? colorScheme.primary : Colors.green;

        return Scaffold(
          appBar: AppBar(
            title: Text(l10n.appBarTitle('detailLoanTitle')),
            actions: [
              ThemeSwitchAction(controller: controller),
              IconButton(
                key: const Key('delete_loan_button'),
                tooltip: l10n.text('delete'),
                icon: const Icon(Icons.delete_outline_rounded),
                onPressed: () => _confirmDelete(context, l10n),
              ),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 26,
                              backgroundColor: colorScheme.primaryContainer,
                              child: Icon(
                                Icons.biotech_rounded,
                                color: colorScheme.onPrimaryContainer,
                                size: 28,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    loan.equipmentName,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge
                                        ?.copyWith(fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(height: 6),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color:
                                          statusColor.withValues(alpha: 0.14),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      isBorrowed
                                          ? l10n.text('borrowed')
                                          : l10n.text('returned'),
                                      style: TextStyle(
                                        color: statusColor,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: 28),
                        _DetailRow(
                          icon: Icons.person_outline,
                          label: l10n.text('borrowerLabel'),
                          value: loan.borrowerName,
                        ),
                        _DetailRow(
                          icon: Icons.badge_outlined,
                          label: l10n.text('nimLabel'),
                          value: '071',
                        ),
                        _DetailRow(
                          icon: Icons.science_outlined,
                          label: l10n.text('labLabel'),
                          value: loan.labName,
                        ),
                        _DetailRow(
                          icon: Icons.location_on_outlined,
                          label: l10n.text('coordinatesLabel'),
                          value: loan.formattedCoordinates,
                        ),
                        _DetailRow(
                          icon: Icons.schedule_rounded,
                          label: l10n.text('borrowedAtLabel'),
                          value: _formatDateTime(loan.borrowedAt),
                        ),
                        if (loan.notes.isNotEmpty)
                          _DetailRow(
                            icon: Icons.note_outlined,
                            label: l10n.text('notesLabel'),
                            value: loan.notes,
                          ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  key: const Key('toggle_status_button'),
                  onPressed: () async {
                    await controller.toggleLoanStatus(loan.id);
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(l10n.text('statusUpdated'))),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        isBorrowed ? Colors.green : colorScheme.primary,
                    foregroundColor: Colors.white,
                  ),
                  icon: Icon(
                    isBorrowed
                        ? Icons.assignment_turned_in_rounded
                        : Icons.assignment_return_rounded,
                  ),
                  label: Text(
                    isBorrowed
                        ? l10n.text('markReturned')
                        : l10n.text('markBorrowed'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 12),
          SizedBox(
            width: 112,
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
