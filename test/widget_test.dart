import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:unprak/main.dart';
import 'package:unprak/models/lab_loan.dart';
import 'package:unprak/providers/app_controller.dart';
import 'package:unprak/services/api_service.dart';
import 'package:unprak/services/local_storage_service.dart';

class InMemoryStorageService extends LocalStorageService {
  List<LabLoan> _loans = [];
  ThemeMode _themeMode = ThemeMode.light;
  Locale _locale = const Locale('id');

  @override
  Future<List<LabLoan>> loadLoans() async => List.of(_loans);

  @override
  Future<void> saveLoans(List<LabLoan> loans) async {
    _loans = List.of(loans);
  }

  @override
  Future<ThemeMode> loadThemeMode() async => _themeMode;

  @override
  Future<void> saveThemeMode(ThemeMode mode) async {
    _themeMode = mode;
  }

  @override
  Future<Locale> loadLocale() async => _locale;

  @override
  Future<void> saveLocale(Locale locale) async {
    _locale = locale;
  }
}

Future<AppController> _createTestController() async {
  final mockClient = MockClient((request) async {
    if (request.method == 'GET') {
      return http.Response(
        jsonEncode([
          {'userId': 1, 'id': 1, 'title': 'Router Mikrotik RB750'},
          {'userId': 2, 'id': 2, 'title': 'Proyektor Epson EB-X500'},
        ]),
        200,
      );
    }
    if (request.method == 'DELETE') {
      return http.Response('{}', 200);
    }
    return http.Response(jsonEncode({'id': 101}), 201);
  });

  final controller = AppController(
    apiService: ApiService(client: mockClient),
    storageService: InMemoryStorageService(),
  );
  await controller.initialize();
  return controller;
}

void main() {
  testWidgets(
      'Tahap 3 & 4: Splash, Drawer, GridView 2 kolom, AppBar #071 & Switch, Form validation',
      (WidgetTester tester) async {
    final controller = await _createTestController();
    await tester.pumpWidget(LabLendApp(controller: controller));
    await tester.pumpAndSettle();

    // Tahap 3: Splash Screen (identitas NIM 071 & default Indonesia)
    expect(find.text('NIM: 071 (Ganjil)'), findsOneWidget);
    expect(find.text('Masuk ke Sistem Peminjaman'), findsOneWidget);

    await tester.tap(find.text('Masuk ke Sistem Peminjaman'));
    await tester.pumpAndSettle();

    // Tahap 4: Home Screen (AppBar #071 | ..., GridView 2 kolom, Switch Tema di AppBar)
    expect(find.text('#071 | Peminjaman Alat Lab'), findsOneWidget);
    expect(find.byKey(const Key('appbar_theme_switch')), findsOneWidget);

    final gridFinder = find.byType(GridView);
    expect(gridFinder, findsOneWidget);
    final gridWidget = tester.widget<GridView>(gridFinder);
    final delegate =
        gridWidget.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount;
    expect(delegate.crossAxisCount, 2);

    // Uji tombol switch Light/Dark Mode pada AppBar
    await tester.tap(find.byKey(const Key('appbar_theme_switch')));
    await tester.pumpAndSettle();
    expect(controller.isDarkMode, isTrue);

    // Buka Form Pinjam Alat Baru via FAB & uji validasi input kosong
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    expect(find.text('#071 | Pinjam Alat'), findsOneWidget);
    await tester.ensureVisible(find.byKey(const Key('submit_loan_button')));
    await tester.tap(find.byKey(const Key('submit_loan_button')));
    await tester.pumpAndSettle();

    expect(find.text('Masukkan nama alat'), findsNWidgets(2));
    expect(find.text('Masukkan nama peminjam'), findsNWidgets(2));
  });

  testWidgets(
      'Tahap 5: Detail ubah status, DELETE item, & Statistik/Pengaturan (ID/EN)',
      (WidgetTester tester) async {
    final controller = await _createTestController();
    await tester.pumpWidget(LabLendApp(controller: controller));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Masuk ke Sistem Peminjaman'));
    await tester.pumpAndSettle();

    // Masuk ke Detail item pertama
    await tester.tap(find.text('Router Mikrotik RB750'));
    await tester.pumpAndSettle();

    expect(find.text('#071 | Status Peminjaman'), findsOneWidget);
    await tester.tap(find.byKey(const Key('toggle_status_button')));
    await tester.pumpAndSettle();

    expect(controller.loans.first.isReturned, isTrue);

    // Kembali ke Home, lalu hapus item kedua via tombol delete di card
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('delete_item_2')));
    await tester.pumpAndSettle();
    expect(controller.totalCount, 1);

    // Buka Drawer -> Statistik & Pengaturan
    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Statistik & Pengaturan'));
    await tester.pumpAndSettle();

    expect(find.text('#071 | Statistik & Pengaturan'), findsOneWidget);

    // Toggle Bahasa ke EN
    await tester.tap(find.text('EN'));
    await tester.pumpAndSettle();
    expect(find.text('#071 | Statistics & Settings'), findsOneWidget);
  });
}
