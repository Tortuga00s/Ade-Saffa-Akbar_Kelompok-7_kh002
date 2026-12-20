import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_id.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('id'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Lab Equipment Lending'**
  String get appTitle;

  /// No description provided for @nimIdentity.
  ///
  /// In en, this message translates to:
  /// **'NIM: 071 (Odd)'**
  String get nimIdentity;

  /// No description provided for @packetTitle.
  ///
  /// In en, this message translates to:
  /// **'Packet 1 (Set B) - Lab Equipment Lending'**
  String get packetTitle;

  /// No description provided for @splashSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Campus laboratory equipment and practicum device lending management system.'**
  String get splashSubtitle;

  /// No description provided for @enterSystem.
  ///
  /// In en, this message translates to:
  /// **'Enter Lending System'**
  String get enterSystem;

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'Lab Equipment Lending'**
  String get homeTitle;

  /// No description provided for @addLoanTitle.
  ///
  /// In en, this message translates to:
  /// **'Borrow Item'**
  String get addLoanTitle;

  /// No description provided for @detailLoanTitle.
  ///
  /// In en, this message translates to:
  /// **'Loan Status'**
  String get detailLoanTitle;

  /// No description provided for @statsSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Statistics & Settings'**
  String get statsSettingsTitle;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Equipment List'**
  String get navHome;

  /// No description provided for @navAdd.
  ///
  /// In en, this message translates to:
  /// **'Borrow Item'**
  String get navAdd;

  /// No description provided for @navStats.
  ///
  /// In en, this message translates to:
  /// **'Statistics & Settings'**
  String get navStats;

  /// No description provided for @borrowed.
  ///
  /// In en, this message translates to:
  /// **'Borrowed'**
  String get borrowed;

  /// No description provided for @returned.
  ///
  /// In en, this message translates to:
  /// **'Returned'**
  String get returned;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @equipmentName.
  ///
  /// In en, this message translates to:
  /// **'Equipment Name'**
  String get equipmentName;

  /// No description provided for @equipmentHint.
  ///
  /// In en, this message translates to:
  /// **'Enter equipment name'**
  String get equipmentHint;

  /// No description provided for @borrowerName.
  ///
  /// In en, this message translates to:
  /// **'Borrower Name'**
  String get borrowerName;

  /// No description provided for @borrowerHint.
  ///
  /// In en, this message translates to:
  /// **'Enter borrower name'**
  String get borrowerHint;

  /// No description provided for @labLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get labLocation;

  /// No description provided for @labHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., Computer Network Lab'**
  String get labHint;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes (Optional)'**
  String get notes;

  /// No description provided for @notesHint.
  ///
  /// In en, this message translates to:
  /// **'Practicum purpose or device condition'**
  String get notesHint;

  /// No description provided for @getLocation.
  ///
  /// In en, this message translates to:
  /// **'Get Lab Coordinates (LBS)'**
  String get getLocation;

  /// No description provided for @gettingLocation.
  ///
  /// In en, this message translates to:
  /// **'Getting coordinates...'**
  String get gettingLocation;

  /// No description provided for @locationCaptured.
  ///
  /// In en, this message translates to:
  /// **'Coordinates captured'**
  String get locationCaptured;

  /// No description provided for @locationNotCaptured.
  ///
  /// In en, this message translates to:
  /// **'Coordinates not captured yet'**
  String get locationNotCaptured;

  /// No description provided for @submitLoan.
  ///
  /// In en, this message translates to:
  /// **'Borrow Item'**
  String get submitLoan;

  /// No description provided for @submitting.
  ///
  /// In en, this message translates to:
  /// **'Saving & posting to API...'**
  String get submitting;

  /// No description provided for @validationEmptyEquipment.
  ///
  /// In en, this message translates to:
  /// **'Enter equipment name'**
  String get validationEmptyEquipment;

  /// No description provided for @validationEmptyBorrower.
  ///
  /// In en, this message translates to:
  /// **'Enter borrower name'**
  String get validationEmptyBorrower;

  /// No description provided for @validationEmptyLab.
  ///
  /// In en, this message translates to:
  /// **'Location cannot be empty'**
  String get validationEmptyLab;

  /// No description provided for @loanAddedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Lending recorded & posted to server'**
  String get loanAddedSuccess;

  /// No description provided for @loanAddedLocalOnly.
  ///
  /// In en, this message translates to:
  /// **'Lending saved locally (server unreachable)'**
  String get loanAddedLocalOnly;

  /// No description provided for @statusUpdated.
  ///
  /// In en, this message translates to:
  /// **'Loan Status updated'**
  String get statusUpdated;

  /// No description provided for @loanDeleted.
  ///
  /// In en, this message translates to:
  /// **'Lending record deleted'**
  String get loanDeleted;

  /// No description provided for @deleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteConfirmTitle;

  /// No description provided for @deleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this lending record?'**
  String get deleteConfirmBody;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @markReturned.
  ///
  /// In en, this message translates to:
  /// **'Mark as Returned'**
  String get markReturned;

  /// No description provided for @markBorrowed.
  ///
  /// In en, this message translates to:
  /// **'Mark as Borrowed'**
  String get markBorrowed;

  /// No description provided for @syncApi.
  ///
  /// In en, this message translates to:
  /// **'Refresh from REST API'**
  String get syncApi;

  /// No description provided for @syncSuccess.
  ///
  /// In en, this message translates to:
  /// **'Initial equipment loaded from REST API'**
  String get syncSuccess;

  /// No description provided for @syncFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load from REST API, showing local data'**
  String get syncFailed;

  /// No description provided for @emptyList.
  ///
  /// In en, this message translates to:
  /// **'No laboratory equipment lending records yet.'**
  String get emptyList;

  /// No description provided for @totalLoans.
  ///
  /// In en, this message translates to:
  /// **'Total Records'**
  String get totalLoans;

  /// No description provided for @borrowedCount.
  ///
  /// In en, this message translates to:
  /// **'Borrowed'**
  String get borrowedCount;

  /// No description provided for @returnedCount.
  ///
  /// In en, this message translates to:
  /// **'Returned'**
  String get returnedCount;

  /// No description provided for @statisticsSection.
  ///
  /// In en, this message translates to:
  /// **'Loan Status Statistics'**
  String get statisticsSection;

  /// No description provided for @settingsSection.
  ///
  /// In en, this message translates to:
  /// **'Application Settings'**
  String get settingsSection;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'App Language'**
  String get language;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @darkModeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Toggle light / dark theme (Orange)'**
  String get darkModeSubtitle;

  /// No description provided for @profileSection.
  ///
  /// In en, this message translates to:
  /// **'Student Profile'**
  String get profileSection;

  /// No description provided for @studentName.
  ///
  /// In en, this message translates to:
  /// **'Ade Saffa Akbar'**
  String get studentName;

  /// No description provided for @studentNim.
  ///
  /// In en, this message translates to:
  /// **'Last 3 NIM: 071 (Odd Category)'**
  String get studentNim;

  /// No description provided for @studentClass.
  ///
  /// In en, this message translates to:
  /// **'Packet 1 (Set B) - Lab Equipment Lending'**
  String get studentClass;

  /// No description provided for @borrowerLabel.
  ///
  /// In en, this message translates to:
  /// **'Borrower Name'**
  String get borrowerLabel;

  /// No description provided for @nimLabel.
  ///
  /// In en, this message translates to:
  /// **'NIM'**
  String get nimLabel;

  /// No description provided for @labLabel.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get labLabel;

  /// No description provided for @coordinatesLabel.
  ///
  /// In en, this message translates to:
  /// **'Location (LBS)'**
  String get coordinatesLabel;

  /// No description provided for @borrowedAtLabel.
  ///
  /// In en, this message translates to:
  /// **'Borrowed At'**
  String get borrowedAtLabel;

  /// No description provided for @notesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notesLabel;

  /// No description provided for @statusLabel.
  ///
  /// In en, this message translates to:
  /// **'Loan Status'**
  String get statusLabel;

  /// No description provided for @quickSelect.
  ///
  /// In en, this message translates to:
  /// **'Quick Pick Equipment:'**
  String get quickSelect;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'id'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'id':
      return AppLocalizationsId();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
