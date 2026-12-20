import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:unprak/models/lab_loan.dart';
import 'package:unprak/providers/app_controller.dart';
import 'package:unprak/services/api_service.dart';
import 'package:unprak/services/local_storage_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  SharedPreferences.setMockInitialValues({});

  group('Tahap 1: Model LabLoan & Serialization Unit Tests', () {
    test('LabLoan toJson and fromJson round-trip', () {
      final loan = LabLoan(
        id: 1,
        equipmentName: 'Router Mikrotik RB750',
        borrowerName: 'Budi Santoso',
        isReturned: false,
        latitude: -6.1754,
        longitude: 106.8272,
      );

      final json = loan.toJson();
      final decoded = LabLoan.fromJson(json);

      expect(decoded.id, 1);
      expect(decoded.equipmentName, 'Router Mikrotik RB750');
      expect(decoded.borrowerName, 'Budi Santoso');
      expect(decoded.isReturned, isFalse);
      expect(decoded.latitude, -6.1754);
      expect(decoded.longitude, 106.8272);
    });
  });

  group('Tahap 2: REST API (GET/POST/DELETE) & Local JSON Storage Tests', () {
    test('ApiService GET /albums?_limit=5 maps title & Mahasiswa Lab {userId}',
        () async {
      final mockClient = MockClient((request) async {
        expect(request.method, 'GET');
        expect(request.url.path, '/albums');
        expect(request.url.queryParameters['_limit'], '5');
        return http.Response(
          jsonEncode([
            {'userId': 1, 'id': 1, 'title': 'quidem molestiae enim'},
            {'userId': 2, 'id': 2, 'title': 'sunt qui excepturi placeat culpa'},
          ]),
          200,
        );
      });

      final api = ApiService(client: mockClient);
      final items = await api.fetchInitialEquipment();

      expect(items.length, 2);
      expect(items[0].id, 1);
      expect(items[0].equipmentName, 'quidem molestiae enim');
      expect(items[0].borrowerName, 'Mahasiswa Lab 1');
      expect(items[0].isReturned, isFalse);
      expect(items[0].latitude, 0.0);
      expect(items[0].longitude, 0.0);
      expect(items[1].borrowerName, 'Mahasiswa Lab 2');
    });

    test('ApiService POST puts NIM 071 in POST title (NIM Ganjil)', () async {
      late Map<String, dynamic> capturedPayload;
      final mockClient = MockClient((request) async {
        expect(request.method, 'POST');
        capturedPayload = jsonDecode(request.body) as Map<String, dynamic>;
        return http.Response(jsonEncode({'id': 101}), 201);
      });

      final api = ApiService(client: mockClient);
      final loan = LabLoan(
        id: 1,
        equipmentName: 'Router Mikrotik RB750',
        borrowerName: 'Budi Santoso',
        isReturned: false,
        latitude: -6.1754,
        longitude: 106.8272,
      );

      final created = await api.submitLoanPost(loan);
      expect(created, isNotNull);
      expect(capturedPayload['title'].toString(), contains('071'));
      expect(capturedPayload['borrowerName'], 'Budi Santoso');
      expect(capturedPayload['isReturned'], isFalse);
      expect(capturedPayload['latitude'], -6.1754);
      expect(capturedPayload['longitude'], 106.8272);
    });

    test('ApiService DELETE sends HTTP DELETE by id & AppController updates',
        () async {
      final tempDir = await Directory.systemTemp.createTemp('lab_test_071');
      addTearDown(() async {
        if (await tempDir.exists()) {
          await tempDir.delete(recursive: true);
        }
      });

      bool deleteCalled = false;
      final mockClient = MockClient((request) async {
        if (request.method == 'GET') {
          return http.Response(
            jsonEncode([
              {'userId': 1, 'id': 1, 'title': 'Oscilloscope Rigol'},
            ]),
            200,
          );
        }
        if (request.method == 'DELETE') {
          expect(request.url.path, '/albums/1');
          deleteCalled = true;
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
      expect(controller.totalCount, 1);
      expect(controller.borrowedCount, 1);

      await controller.toggleLoanStatus(1);
      expect(controller.borrowedCount, 0);
      expect(controller.returnedCount, 1);

      final deletedOnApi = await controller.deleteLoan(1);
      expect(deleteCalled, isTrue);
      expect(deletedOnApi, isTrue);
      expect(controller.totalCount, 0);
    });
  });
}
