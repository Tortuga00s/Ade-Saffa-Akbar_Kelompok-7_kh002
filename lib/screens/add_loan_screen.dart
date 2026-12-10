import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../providers/app_controller.dart';
import '../widgets/theme_switch_action.dart';

class AddLoanScreen extends StatefulWidget {
  final AppController controller;

  const AddLoanScreen({super.key, required this.controller});

  @override
  State<AddLoanScreen> createState() => _AddLoanScreenState();
}

class _AddLoanScreenState extends State<AddLoanScreen> {
  final _formKey = GlobalKey<FormState>();
  final _equipmentController = TextEditingController();
  final _borrowerController = TextEditingController();
  final _labController = TextEditingController(text: 'Lab Jaringan Komputer');
  final _notesController = TextEditingController();

  double? _latitude;
  double? _longitude;
  bool _isGettingLocation = false;

  static const List<String> _quickEquipments = [
    'Router Cisco RV340',
    'Proyektor Epson EB-X500',
    'Oscilloscope Rigol',
    'Kabel LAN Cat6',
  ];

  @override
  void dispose() {
    _equipmentController.dispose();
    _borrowerController.dispose();
    _labController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _captureLocation() async {
    final l10n = AppLocalizations.of(context);
    setState(() => _isGettingLocation = true);

    final result = await widget.controller.locationService
        .getCurrentLabLocation();

    if (!mounted) return;
    setState(() {
      _latitude = result.latitude;
      _longitude = result.longitude;
      _isGettingLocation = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          result.message ??
              '${l10n.text('locationCaptured')}: ${result.latitude.toStringAsFixed(5)}, ${result.longitude.toStringAsFixed(5)}',
        ),
      ),
    );
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    final l10n = AppLocalizations.of(context);
    final apiSuccess = await widget.controller.addLoan(
      equipmentName: _equipmentController.text,
      borrowerName: _borrowerController.text,
      labName: _labController.text,
      notes: _notesController.text,
      latitude: _latitude,
      longitude: _longitude,
    );

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          apiSuccess
              ? l10n.text('loanAddedSuccess')
              : l10n.text('loanAddedLocalOnly'),
        ),
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final isSubmitting = widget.controller.isSubmitting;

        return Scaffold(
          appBar: AppBar(
            title: Text(l10n.appBarTitle('addLoanTitle')),
            actions: [
              ThemeSwitchAction(controller: widget.controller),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.text('quickSelect'),
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: _quickEquipments.map((item) {
                      return ActionChip(
                        label: Text(item),
                        onPressed: () {
                          _equipmentController.text = item;
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    key: const Key('equipment_field'),
                    controller: _equipmentController,
                    decoration: InputDecoration(
                      labelText: l10n.text('equipmentName'),
                      hintText: l10n.text('equipmentHint'),
                      prefixIcon: const Icon(Icons.devices_other_rounded),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return l10n.text('validationEmptyEquipment');
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    key: const Key('borrower_field'),
                    controller: _borrowerController,
                    decoration: InputDecoration(
                      labelText: l10n.text('borrowerName'),
                      hintText: l10n.text('borrowerHint'),
                      prefixIcon: const Icon(Icons.person_outline_rounded),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return l10n.text('validationEmptyBorrower');
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    key: const Key('lab_field'),
                    controller: _labController,
                    decoration: InputDecoration(
                      labelText: l10n.text('labLocation'),
                      hintText: l10n.text('labHint'),
                      prefixIcon: const Icon(Icons.science_outlined),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return l10n.text('validationEmptyLab');
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    key: const Key('notes_field'),
                    controller: _notesController,
                    maxLines: 2,
                    decoration: InputDecoration(
                      labelText: l10n.text('notes'),
                      hintText: l10n.text('notesHint'),
                      prefixIcon: const Icon(Icons.note_alt_outlined),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.my_location_rounded,
                                color: colorScheme.primary,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  _latitude != null && _longitude != null
                                      ? '${_latitude!.toStringAsFixed(5)}, ${_longitude!.toStringAsFixed(5)}'
                                      : l10n.text('locationNotCaptured'),
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          OutlinedButton.icon(
                            key: const Key('lbs_button'),
                            onPressed: _isGettingLocation || isSubmitting
                                ? null
                                : _captureLocation,
                            icon: _isGettingLocation
                                ? const SizedBox(
                                    width: 16,
                                    height: 16,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Icon(Icons.gps_fixed_rounded),
                            label: Text(
                              _isGettingLocation
                                  ? l10n.text('gettingLocation')
                                  : l10n.text('getLocation'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    key: const Key('submit_loan_button'),
                    onPressed: isSubmitting ? null : _submitForm,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colorScheme.primary,
                      foregroundColor: colorScheme.onPrimary,
                    ),
                    icon: isSubmitting
                        ? SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: colorScheme.onPrimary,
                            ),
                          )
                        : const Icon(Icons.send_rounded),
                    label: Text(
                      isSubmitting
                          ? l10n.text('submitting')
                          : l10n.text('submitLoan'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
