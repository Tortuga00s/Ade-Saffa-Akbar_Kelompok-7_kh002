import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:unprak/main.dart';
import 'package:unprak/providers/app_controller.dart';
import 'package:unprak/services/api_service.dart';
import 'package:unprak/services/local_storage_service.dart';

Future<AppController> _createTestController(Directory tempDir) async {
  SharedPreferences.setMockInitialValues({});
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
    storageService: LocalStorageService(
      directoryProvider: () async => tempDir,
    ),
  );
  await controller.initialize();
  return controller;
}

void main() {
  testWidgets(
      'Tahap 3 & 4: Splash, Drawer, GridView 2 kolom, AppBar #071 & Switch, Form validation',
      (WidgetTester tester) async {
    final tempDir = await Directory.systemTemp.createTemp('widget_test_1');
    addTearDown(() async {
      if (await tempDir.exists()) {
        await tempDir.delete(recursive: true);
      }
    });

    final controller = await _createTestController(tempDir);
    await tester.pumpWidget(LabLendApp(controller: controller));
    await tester.pumpAndSettle();

    // Tahap 3: Splash Screen (identitas NIM 071 & default Indonesia)
    expect(find.text('NIM: 071 (Ganjil)'), findsOneWidget);
    expect(find.text('Masuk ke Sistem Peminjaman'), findsOneWidget);

    await tester.tap(find.text('Masuk ke Sistem Peminjaman'));
    await tester.pumpAndSettle();

    // Tahap 4: Home Screen (AppBar #071 | ..., GridView 2 kolom, Switch Tema di AppBar)
    expect(find.text('#071 | Daftar Alat Lab'), findsOneWidget);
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

    expect(find.text('#071 | Pinjam Alat Baru'), findsOneWidget);
    await tester.ensureVisible(find.byKey(const Key('submit_loan_button')));
    await tester.tap(find.byKey(const Key('submit_loan_button')));
    await tester.pumpAndSettle();

    expect(find.text('Nama alat tidak boleh kosong'), findsOneWidget);
    expect(find.text('Nama peminjam tidak boleh kosong'), findsOneWidget);
  });

  testWidgets(
      'Tahap 5: Detail ubah status, DELETE item, & Statistik/Pengaturan (ID/EN)',
      (WidgetTester tester) async {
    final tempDir = await Directory.systemTemp.createTemp('widget_test_2');
    addTearDown(() async {
      if (await tempDir.exists()) {
        await tempDir.delete(recursive: true);
      }
    });

    final controller = await _createTestController(tempDir);
    await tester.pumpWidget(LabLendApp(controller: controller));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Masuk ke Sistem Peminjaman'));
    await tester.pumpAndSettle();

    // Masuk ke Detail item pertama
    await tester.tap(find.text('Router Mikrotik RB750'));
    await tester.pumpAndSettle();

    expect(find.text('#071 | Detail Peminjaman'), findsOneWidget);
    await tester.tap(find.byKey(const Key('toggle_status_button')));
    await tester.pumpAndSettle();

    expect(controller.loans.first.isReturned, isTrue);

    // Kembali ke Home, lalu hapus item kedua via tombol delete di card
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('delete_item_2')));
    await tester.pumpAndSettle();
    expect(controller.totalCount, 1);

    // Buka Drawer -> Statistik & Pengaturan
    await tester.tap(find.byTooltip('Open navigation menu'));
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
