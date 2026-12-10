// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Peminjaman Alat Lab';

  @override
  String get nimIdentity => 'NIM: 071 (Ganjil)';

  @override
  String get packetTitle => 'Paket 1 (Set B) - Peminjaman Alat Laboratorium';

  @override
  String get splashSubtitle =>
      'Sistem pencatatan peminjaman perangkat dan alat praktikum laboratorium kampus.';

  @override
  String get enterSystem => 'Masuk ke Sistem Peminjaman';

  @override
  String get homeTitle => 'Peminjaman Alat Lab';

  @override
  String get addLoanTitle => 'Pinjam Alat';

  @override
  String get detailLoanTitle => 'Status Peminjaman';

  @override
  String get statsSettingsTitle => 'Statistik & Pengaturan';

  @override
  String get navHome => 'Daftar Peminjaman';

  @override
  String get navAdd => 'Pinjam Alat';

  @override
  String get navStats => 'Statistik & Pengaturan';

  @override
  String get borrowed => 'Dipinjam';

  @override
  String get returned => 'Dikembalikan';

  @override
  String get all => 'Semua';

  @override
  String get equipmentName => 'Nama Alat';

  @override
  String get equipmentHint => 'Masukkan nama alat';

  @override
  String get borrowerName => 'Nama Peminjam';

  @override
  String get borrowerHint => 'Masukkan nama peminjam';

  @override
  String get labLocation => 'Lokasi';

  @override
  String get labHint => 'Contoh: Lab Jaringan Komputer';

  @override
  String get notes => 'Catatan (Opsional)';

  @override
  String get notesHint => 'Keperluan praktikum atau kondisi alat';

  @override
  String get getLocation => 'Ambil Koordinat Lab (LBS)';

  @override
  String get gettingLocation => 'Mengambil koordinat...';

  @override
  String get locationCaptured => 'Koordinat berhasil diambil';

  @override
  String get locationNotCaptured => 'Koordinat belum diambil';

  @override
  String get submitLoan => 'Pinjam Alat';

  @override
  String get submitting => 'Menyimpan & mengirim ke API...';

  @override
  String get validationEmptyEquipment => 'Masukkan nama alat';

  @override
  String get validationEmptyBorrower => 'Masukkan nama peminjam';

  @override
  String get validationEmptyLab => 'Lokasi tidak boleh kosong';

  @override
  String get loanAddedSuccess =>
      'Peminjaman berhasil dicatat & dikirim ke server';

  @override
  String get loanAddedLocalOnly =>
      'Peminjaman disimpan lokal (server offline/gagal dijangkau)';

  @override
  String get statusUpdated => 'Status Peminjaman diperbarui';

  @override
  String get loanDeleted => 'Data peminjaman dihapus';

  @override
  String get deleteConfirmTitle => 'Hapus';

  @override
  String get deleteConfirmBody =>
      'Apakah Anda yakin ingin menghapus data peminjaman ini?';

  @override
  String get cancel => 'Batal';

  @override
  String get delete => 'Hapus';

  @override
  String get markReturned => 'Tandai Dikembalikan';

  @override
  String get markBorrowed => 'Tandai Dipinjam';

  @override
  String get syncApi => 'Muat Ulang dari REST API';

  @override
  String get syncSuccess => 'Data awal berhasil dimuat dari REST API';

  @override
  String get syncFailed => 'Gagal memuat dari REST API, menampilkan data lokal';

  @override
  String get emptyList => 'Belum ada data peminjaman alat laboratorium.';

  @override
  String get totalLoans => 'Total Peminjaman';

  @override
  String get borrowedCount => 'Dipinjam';

  @override
  String get returnedCount => 'Dikembalikan';

  @override
  String get statisticsSection => 'Statistik Status Peminjaman';

  @override
  String get settingsSection => 'Pengaturan Aplikasi';

  @override
  String get language => 'Bahasa Aplikasi';

  @override
  String get darkMode => 'Mode Gelap';

  @override
  String get darkModeSubtitle => 'Ubah tampilan tema terang / gelap (Oranye)';

  @override
  String get profileSection => 'Profil Mahasiswa';

  @override
  String get studentName => 'Ade Saffa Akbar';

  @override
  String get studentNim => 'NIM Akhir: 071 (Kategori Ganjil)';

  @override
  String get studentClass => 'Paket 1 (Set B) - Peminjaman Alat Laboratorium';

  @override
  String get borrowerLabel => 'Nama Peminjam';

  @override
  String get nimLabel => 'NIM';

  @override
  String get labLabel => 'Lokasi';

  @override
  String get coordinatesLabel => 'Lokasi (LBS)';

  @override
  String get borrowedAtLabel => 'Waktu Pinjam';

  @override
  String get notesLabel => 'Catatan';

  @override
  String get statusLabel => 'Status Peminjaman';

  @override
  String get quickSelect => 'Pilih Cepat Alat:';
}
