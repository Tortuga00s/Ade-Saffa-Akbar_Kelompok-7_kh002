import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  const AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    final result = Localizations.of<AppLocalizations>(context, AppLocalizations);
    assert(result != null, 'No AppLocalizations found in context');
    return result!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const List<Locale> supportedLocales = [
    Locale('id'),
    Locale('en'),
  ];

  bool get isIndonesian => locale.languageCode == 'id';

  static const Map<String, Map<String, String>> _localizedValues = {
    'id': {
      'appTitle': 'Peminjaman Alat Lab',
      'nimIdentity': 'NIM: 071 (Ganjil)',
      'packetTitle': 'Paket 1 (Set B) - Peminjaman Alat Laboratorium',
      'splashSubtitle':
          'Sistem pencatatan peminjaman perangkat dan alat praktikum laboratorium kampus.',
      'enterSystem': 'Masuk ke Sistem Peminjaman',
      'homeTitle': 'Daftar Alat Lab',
      'addLoanTitle': 'Pinjam Alat Baru',
      'detailLoanTitle': 'Detail Peminjaman',
      'statsSettingsTitle': 'Statistik & Pengaturan',
      'navHome': 'Daftar Peminjaman',
      'navAdd': 'Pinjam Alat Baru',
      'navStats': 'Statistik & Pengaturan',
      'borrowed': 'Dipinjam',
      'returned': 'Dikembalikan',
      'all': 'Semua',
      'equipmentName': 'Nama Alat',
      'equipmentHint': 'Contoh: Router, Proyektor, Oscilloscope, Kabel LAN',
      'borrowerName': 'Nama Peminjam',
      'borrowerHint': 'Masukkan nama lengkap mahasiswa',
      'labLocation': 'Lokasi Laboratorium',
      'labHint': 'Contoh: Lab Jaringan Komputer',
      'notes': 'Catatan (Opsional)',
      'notesHint': 'Keperluan praktikum atau kondisi alat',
      'getLocation': 'Ambil Koordinat Lab (LBS)',
      'gettingLocation': 'Mengambil koordinat...',
      'locationCaptured': 'Koordinat berhasil diambil',
      'locationNotCaptured': 'Koordinat belum diambil',
      'submitLoan': 'Ajukan Peminjaman',
      'submitting': 'Menyimpan & mengirim ke API...',
      'validationEmptyEquipment': 'Nama alat tidak boleh kosong',
      'validationEmptyBorrower': 'Nama peminjam tidak boleh kosong',
      'validationEmptyLab': 'Lokasi laboratorium tidak boleh kosong',
      'loanAddedSuccess': 'Peminjaman berhasil dicatat & dikirim ke server',
      'loanAddedLocalOnly':
          'Peminjaman disimpan lokal (server offline/gagal dijangkau)',
      'statusUpdated': 'Status peminjaman diperbarui',
      'loanDeleted': 'Data peminjaman dihapus',
      'deleteConfirmTitle': 'Hapus Data Peminjaman',
      'deleteConfirmBody':
          'Apakah Anda yakin ingin menghapus data peminjaman ini?',
      'cancel': 'Batal',
      'delete': 'Hapus',
      'markReturned': 'Tandai Dikembalikan',
      'markBorrowed': 'Tandai Dipinjam',
      'syncApi': 'Muat Ulang dari REST API',
      'syncSuccess': 'Data awal berhasil dimuat dari REST API',
      'syncFailed': 'Gagal memuat dari REST API, menampilkan data lokal',
      'emptyList': 'Belum ada data peminjaman alat laboratorium.',
      'totalLoans': 'Total Peminjaman',
      'borrowedCount': 'Sedang Dipinjam',
      'returnedCount': 'Sudah Dikembalikan',
      'statisticsSection': 'Statistik Peminjaman Alat',
      'settingsSection': 'Pengaturan Aplikasi',
      'language': 'Bahasa Aplikasi',
      'indonesian': 'Indonesia (Default)',
      'english': 'Inggris (English)',
      'darkMode': 'Tema Gelap',
      'darkModeSubtitle': 'Ubah tampilan tema terang / gelap (Oranye)',
      'profileSection': 'Profil Mahasiswa',
      'studentName': 'Ade Saffa Akbar',
      'studentNim': 'NIM Akhir: 071 (Kategori Ganjil)',
      'studentClass': 'Paket 1 (Set B) - Lab Equipment Lending',
      'borrowerLabel': 'Peminjam',
      'nimLabel': 'NIM',
      'labLabel': 'Laboratorium',
      'coordinatesLabel': 'Koordinat LBS',
      'borrowedAtLabel': 'Waktu Pinjam',
      'returnedAtLabel': 'Waktu Kembali',
      'notesLabel': 'Catatan',
      'statusLabel': 'Status',
      'quickSelect': 'Pilih Cepat Alat:',
    },
    'en': {
      'appTitle': 'Lab Equipment Lending',
      'nimIdentity': 'NIM: 071 (Odd)',
      'packetTitle': 'Packet 1 (Set B) - Lab Equipment Lending',
      'splashSubtitle':
          'Campus laboratory equipment and practicum device lending management system.',
      'enterSystem': 'Enter Lending System',
      'homeTitle': 'Lab Equipment List',
      'addLoanTitle': 'Borrow New Equipment',
      'detailLoanTitle': 'Lending Detail',
      'statsSettingsTitle': 'Statistics & Settings',
      'navHome': 'Equipment List',
      'navAdd': 'Borrow Equipment',
      'navStats': 'Statistics & Settings',
      'borrowed': 'Borrowed',
      'returned': 'Returned',
      'all': 'All',
      'equipmentName': 'Equipment Name',
      'equipmentHint': 'e.g., Router, Projector, Oscilloscope, LAN Cable',
      'borrowerName': 'Borrower Name',
      'borrowerHint': 'Enter student full name',
      'labLocation': 'Laboratory Location',
      'labHint': 'e.g., Computer Network Lab',
      'notes': 'Notes (Optional)',
      'notesHint': 'Practicum purpose or device condition',
      'getLocation': 'Get Lab Coordinates (LBS)',
      'gettingLocation': 'Getting coordinates...',
      'locationCaptured': 'Coordinates captured',
      'locationNotCaptured': 'Coordinates not captured yet',
      'submitLoan': 'Submit Lending Request',
      'submitting': 'Saving & posting to API...',
      'validationEmptyEquipment': 'Equipment name cannot be empty',
      'validationEmptyBorrower': 'Borrower name cannot be empty',
      'validationEmptyLab': 'Laboratory location cannot be empty',
      'loanAddedSuccess': 'Lending recorded & posted to server',
      'loanAddedLocalOnly':
          'Lending saved locally (server unreachable)',
      'statusUpdated': 'Lending status updated',
      'loanDeleted': 'Lending record deleted',
      'deleteConfirmTitle': 'Delete Lending Record',
      'deleteConfirmBody':
          'Are you sure you want to delete this lending record?',
      'cancel': 'Cancel',
      'delete': 'Delete',
      'markReturned': 'Mark as Returned',
      'markBorrowed': 'Mark as Borrowed',
      'syncApi': 'Refresh from REST API',
      'syncSuccess': 'Initial equipment loaded from REST API',
      'syncFailed': 'Failed to load from REST API, showing local data',
      'emptyList': 'No laboratory equipment lending records yet.',
      'totalLoans': 'Total Records',
      'borrowedCount': 'Currently Borrowed',
      'returnedCount': 'Returned',
      'statisticsSection': 'Equipment Lending Statistics',
      'settingsSection': 'Application Settings',
      'language': 'App Language',
      'indonesian': 'Indonesian (Default)',
      'english': 'English',
      'darkMode': 'Dark Theme',
      'darkModeSubtitle': 'Toggle light / dark theme (Orange)',
      'profileSection': 'Student Profile',
      'studentName': 'Ade Saffa Akbar',
      'studentNim': 'Last 3 NIM: 071 (Odd Category)',
      'studentClass': 'Packet 1 (Set B) - Lab Equipment Lending',
      'borrowerLabel': 'Borrower',
      'nimLabel': 'NIM',
      'labLabel': 'Laboratory',
      'coordinatesLabel': 'LBS Coordinates',
      'borrowedAtLabel': 'Borrowed At',
      'returnedAtLabel': 'Returned At',
      'notesLabel': 'Notes',
      'statusLabel': 'Status',
      'quickSelect': 'Quick Pick Equipment:',
    },
  };

  String text(String key) {
    return _localizedValues[locale.languageCode]?[key] ??
        _localizedValues['id']?[key] ??
        key;
  }

  /// AppBar format wajib NIM Ganjil: #[3DigitNIM] | [Judul]
  String appBarTitle(String titleKey) => '#071 | ${text(titleKey)}';
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['id', 'en'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
