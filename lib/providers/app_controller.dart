import 'package:flutter/material.dart';
import '../models/lab_loan.dart';
import '../services/api_service.dart';
import '../services/local_storage_service.dart';
import '../services/location_service.dart';

class AppController extends ChangeNotifier {
  final ApiService apiService;
  final LocalStorageService storageService;
  final LocationService locationService;

  AppController({
    ApiService? apiService,
    LocalStorageService? storageService,
    LocationService? locationService,
  })  : apiService = apiService ?? ApiService(),
        storageService = storageService ?? LocalStorageService(),
        locationService = locationService ?? LocationService();

  List<LabLoan> _loans = [];
  ThemeMode _themeMode = ThemeMode.light;
  Locale _locale = const Locale('id'); // Default Indonesia (NIM Ganjil)
  bool _isLoading = false;
  bool _isSubmitting = false;

  List<LabLoan> get loans => List.unmodifiable(_loans);
  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;
  Locale get locale => _locale;
  bool get isLoading => _isLoading;
  bool get isSubmitting => _isSubmitting;

  int get totalCount => _loans.length;
  int get borrowedCount => _loans.where((item) => !item.isReturned).length;
  int get returnedCount => _loans.where((item) => item.isReturned).length;

  LabLoan? findById(int id) {
    for (final loan in _loans) {
      if (loan.id == id) return loan;
    }
    return null;
  }

  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();

    _themeMode = await storageService.loadThemeMode();
    _locale = await storageService.loadLocale();

    final localLoans = await storageService.loadLoans();
    if (localLoans.isNotEmpty) {
      _loans = localLoans;
    } else {
      try {
        final apiLoans = await apiService.fetchInitialEquipment();
        _loans = apiLoans;
        await storageService.saveLoans(_loans);
      } catch (_) {
        _loans = _fallbackSeedLoans();
        await storageService.saveLoans(_loans);
      }
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<bool> refreshFromApi() async {
    _isLoading = true;
    notifyListeners();
    try {
      final apiLoans = await apiService.fetchInitialEquipment();
      final customLoans = _loans.where((item) => item.id >= 1000).toList();
      _loans = [...customLoans, ...apiLoans];
      await storageService.saveLoans(_loans);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (_) {
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Menambahkan peminjaman baru ke Local JSON & mengirim POST ke REST API.
  Future<bool> addLoan({
    required String equipmentName,
    required String borrowerName,
    required String labName,
    String notes = '',
    double? latitude,
    double? longitude,
  }) async {
    _isSubmitting = true;
    notifyListeners();

    final localId = DateTime.now().millisecondsSinceEpoch;
    var newLoan = LabLoan(
      id: localId,
      equipmentName: equipmentName.trim(),
      borrowerName: borrowerName.trim(),
      isReturned: false,
      latitude: latitude ?? 0.0,
      longitude: longitude ?? 0.0,
      labName: labName.trim(),
      notes: notes.trim(),
      borrowedAt: DateTime.now(),
    );

    bool apiSuccess = false;
    try {
      final posted = await apiService.submitLoanPost(newLoan);
      if (posted != null) {
        apiSuccess = true;
        // Gunakan ID unik lokal jika server mengembalikan ID duplikat (misal 101)
        final exists = _loans.any((element) => element.id == posted.id);
        newLoan = exists ? newLoan : posted;
      }
    } catch (_) {
      apiSuccess = false;
    }

    _loans = [newLoan, ..._loans];
    await storageService.saveLoans(_loans);

    _isSubmitting = false;
    notifyListeners();
    return apiSuccess;
  }

  Future<void> toggleLoanStatus(int id) async {
    final index = _loans.indexWhere((element) => element.id == id);
    if (index == -1) return;

    final current = _loans[index];
    _loans[index] = current.copyWith(
      isReturned: !current.isReturned,
    );

    await storageService.saveLoans(_loans);
    notifyListeners();
  }

  /// Menghapus data lokal sekaligus mengirim HTTP DELETE ke REST API.
  Future<bool> deleteLoan(int id) async {
    _loans.removeWhere((element) => element.id == id);
    await storageService.saveLoans(_loans);
    notifyListeners();

    try {
      return await apiService.deleteLoanById(id);
    } catch (_) {
      return false;
    }
  }

  Future<void> toggleTheme(bool dark) async {
    _themeMode = dark ? ThemeMode.dark : ThemeMode.light;
    await storageService.saveThemeMode(_themeMode);
    notifyListeners();
  }

  Future<void> setLocale(Locale newLocale) async {
    if (_locale.languageCode == newLocale.languageCode) return;
    _locale = newLocale;
    await storageService.saveLocale(_locale);
    notifyListeners();
  }

  List<LabLoan> _fallbackSeedLoans() {
    return [
      LabLoan(
        id: 1,
        equipmentName: 'Router Mikrotik RB750',
        borrowerName: 'Mahasiswa Lab 1',
        isReturned: false,
        latitude: 0.0,
        longitude: 0.0,
        labName: 'Lab Jaringan Komputer',
        notes: 'Praktikum Routing & Switching',
      ),
      LabLoan(
        id: 2,
        equipmentName: 'Proyektor Epson EB-X500',
        borrowerName: 'Mahasiswa Lab 1',
        isReturned: false,
        latitude: 0.0,
        longitude: 0.0,
        labName: 'Lab Multimedia',
        notes: 'Presentasi Praktikum',
      ),
      LabLoan(
        id: 3,
        equipmentName: 'Oscilloscope Rigol DS1054Z',
        borrowerName: 'Mahasiswa Lab 2',
        isReturned: false,
        latitude: 0.0,
        longitude: 0.0,
        labName: 'Lab Elektronika Dasar',
        notes: 'Pengukuran gelombang',
      ),
    ];
  }
}
