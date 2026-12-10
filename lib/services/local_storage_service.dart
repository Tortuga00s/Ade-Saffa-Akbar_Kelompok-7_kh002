import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/lab_loan.dart';

class LocalStorageService {
  static const String _fileName = 'lab_loans_071.json';
  static const String _themeKey = 'is_dark_mode_071';
  static const String _localeKey = 'locale_code_071';

  final Future<Directory> Function()? directoryProvider;

  LocalStorageService({this.directoryProvider});

  Future<File> _getLoansFile() async {
    final dir = directoryProvider != null
        ? await directoryProvider!()
        : await getApplicationDocumentsDirectory();
    return File('${dir.path}/$_fileName');
  }

  Future<List<LabLoan>> loadLoans() async {
    try {
      final file = await _getLoansFile();
      if (!await file.exists()) {
        return [];
      }
      final raw = await file.readAsString();
      if (raw.trim().isEmpty) {
        return [];
      }
      final List<dynamic> decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .map((e) => LabLoan.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveLoans(List<LabLoan> loans) async {
    final file = await _getLoansFile();
    final encoded = jsonEncode(loans.map((e) => e.toJson()).toList());
    await file.writeAsString(encoded, flush: true);
  }

  Future<ThemeMode> loadThemeMode() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final isDark = prefs.getBool(_themeKey) ?? false;
      return isDark ? ThemeMode.dark : ThemeMode.light;
    } catch (_) {
      return ThemeMode.light;
    }
  }

  Future<void> saveThemeMode(ThemeMode mode) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_themeKey, mode == ThemeMode.dark);
    } catch (_) {
      // Ignore preference persistence errors in constrained test environments
    }
  }

  /// Default bahasa untuk NIM Ganjil adalah Indonesia ('id')
  Future<Locale> loadLocale() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final code = prefs.getString(_localeKey) ?? 'id';
      return Locale(code == 'en' ? 'en' : 'id');
    } catch (_) {
      return const Locale('id');
    }
  }

  Future<void> saveLocale(Locale locale) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_localeKey, locale.languageCode);
    } catch (_) {
      // Ignore preference persistence errors in constrained test environments
    }
  }
}
