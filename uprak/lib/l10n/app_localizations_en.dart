// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Lab Equipment Lending';

  @override
  String get nimIdentity => 'NIM: 071 (Odd)';

  @override
  String get packetTitle => 'Packet 1 (Set B) - Lab Equipment Lending';

  @override
  String get splashSubtitle =>
      'Campus laboratory equipment and practicum device lending management system.';

  @override
  String get enterSystem => 'Enter Lending System';

  @override
  String get homeTitle => 'Lab Equipment Lending';

  @override
  String get addLoanTitle => 'Borrow Item';

  @override
  String get detailLoanTitle => 'Loan Status';

  @override
  String get statsSettingsTitle => 'Statistics & Settings';

  @override
  String get navHome => 'Equipment List';

  @override
  String get navAdd => 'Borrow Item';

  @override
  String get navStats => 'Statistics & Settings';

  @override
  String get borrowed => 'Borrowed';

  @override
  String get returned => 'Returned';

  @override
  String get all => 'All';

  @override
  String get equipmentName => 'Equipment Name';

  @override
  String get equipmentHint => 'Enter equipment name';

  @override
  String get borrowerName => 'Borrower Name';

  @override
  String get borrowerHint => 'Enter borrower name';

  @override
  String get labLocation => 'Location';

  @override
  String get labHint => 'e.g., Computer Network Lab';

  @override
  String get notes => 'Notes (Optional)';

  @override
  String get notesHint => 'Practicum purpose or device condition';

  @override
  String get getLocation => 'Get Lab Coordinates (LBS)';

  @override
  String get gettingLocation => 'Getting coordinates...';

  @override
  String get locationCaptured => 'Coordinates captured';

  @override
  String get locationNotCaptured => 'Coordinates not captured yet';

  @override
  String get submitLoan => 'Borrow Item';

  @override
  String get submitting => 'Saving & posting to API...';

  @override
  String get validationEmptyEquipment => 'Enter equipment name';

  @override
  String get validationEmptyBorrower => 'Enter borrower name';

  @override
  String get validationEmptyLab => 'Location cannot be empty';

  @override
  String get loanAddedSuccess => 'Lending recorded & posted to server';

  @override
  String get loanAddedLocalOnly => 'Lending saved locally (server unreachable)';

  @override
  String get statusUpdated => 'Loan Status updated';

  @override
  String get loanDeleted => 'Lending record deleted';

  @override
  String get deleteConfirmTitle => 'Delete';

  @override
  String get deleteConfirmBody =>
      'Are you sure you want to delete this lending record?';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get markReturned => 'Mark as Returned';

  @override
  String get markBorrowed => 'Mark as Borrowed';

  @override
  String get syncApi => 'Refresh from REST API';

  @override
  String get syncSuccess => 'Initial equipment loaded from REST API';

  @override
  String get syncFailed => 'Failed to load from REST API, showing local data';

  @override
  String get emptyList => 'No laboratory equipment lending records yet.';

  @override
  String get totalLoans => 'Total Records';

  @override
  String get borrowedCount => 'Borrowed';

  @override
  String get returnedCount => 'Returned';

  @override
  String get statisticsSection => 'Loan Status Statistics';

  @override
  String get settingsSection => 'Application Settings';

  @override
  String get language => 'App Language';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get darkModeSubtitle => 'Toggle light / dark theme (Orange)';

  @override
  String get profileSection => 'Student Profile';

  @override
  String get studentName => 'Ade Saffa Akbar';

  @override
  String get studentNim => 'Last 3 NIM: 071 (Odd Category)';

  @override
  String get studentClass => 'Packet 1 (Set B) - Lab Equipment Lending';

  @override
  String get borrowerLabel => 'Borrower Name';

  @override
  String get nimLabel => 'NIM';

  @override
  String get labLabel => 'Location';

  @override
  String get coordinatesLabel => 'Location (LBS)';

  @override
  String get borrowedAtLabel => 'Borrowed At';

  @override
  String get notesLabel => 'Notes';

  @override
  String get statusLabel => 'Loan Status';

  @override
  String get quickSelect => 'Quick Pick Equipment:';
}
