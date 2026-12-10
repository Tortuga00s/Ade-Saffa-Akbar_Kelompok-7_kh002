import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/lab_loan.dart';

class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  static const String studentNim = '071';

  final http.Client client;

  ApiService({http.Client? client}) : client = client ?? http.Client();

  /// GET: Mengambil daftar alat awal dari https://jsonplaceholder.typicode.com/albums?_limit=5
  /// - field `title` -> `equipmentName`
  /// - `borrowerName` -> 'Mahasiswa Lab {userId}'
  /// - `isReturned` -> false
  /// - koordinat default -> (0.0, 0.0)
  Future<List<LabLoan>> fetchInitialEquipment() async {
    final uri = Uri.parse('$baseUrl/albums?_limit=5');
    final response = await client.get(uri).timeout(const Duration(seconds: 10));

    if (response.statusCode != 200) {
      throw Exception('HTTP ${response.statusCode}: Failed to fetch albums');
    }

    final List<dynamic> decoded = jsonDecode(response.body) as List<dynamic>;
    return decoded.map((item) {
      final map = item as Map<String, dynamic>;
      return LabLoan.fromJson({
        'id': map['id'],
        'title': map['title'],
        'userId': map['userId'],
        'isReturned': false,
        'latitude': 0.0,
        'longitude': 0.0,
      });
    }).toList();
  }

  /// POST: Mengirim data baru ke endpoint /albums dengan NIM di judul POST (aturan NIM Ganjil).
  Future<LabLoan?> submitLoanPost(LabLoan loan) async {
    final uri = Uri.parse('$baseUrl/albums');
    final payload = {
      'title': '[$studentNim] ${loan.equipmentName}',
      'borrowerName': loan.borrowerName,
      'isReturned': loan.isReturned,
      'latitude': loan.latitude,
      'longitude': loan.longitude,
      'userId': 1,
    };

    final response = await client
        .post(
          uri,
          headers: {'Content-Type': 'application/json; charset=UTF-8'},
          body: jsonEncode(payload),
        )
        .timeout(const Duration(seconds: 10));

    if (response.statusCode == 201 || response.statusCode == 200) {
      final decoded = jsonDecode(response.body) as Map<String, dynamic>;
      final createdId = (decoded['id'] as num?)?.toInt() ?? loan.id;
      return loan.copyWith(id: createdId);
    }
    return null;
  }

  /// DELETE: Mengirim HTTP DELETE berdasarkan ID item ke /albums/{id}
  Future<bool> deleteLoanById(int id) async {
    final uri = Uri.parse('$baseUrl/albums/$id');
    final response =
        await client.delete(uri).timeout(const Duration(seconds: 10));
    return response.statusCode == 200 || response.statusCode == 204;
  }
}
