import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../models/meal.dart';

/// Exception khusus agar pesan error mudah ditampilkan di UI.
class MealException implements Exception {
  final String message;
  const MealException(this.message);

  @override
  String toString() => message;
}

/// Service: hanya mengurus HTTP GET + parsing JSON, tanpa kode UI.
class MealService {
  static const _baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  final http.Client _client;
  MealService({http.Client? client}) : _client = client ?? http.Client();

  /// Cari makanan berdasarkan nama (endpoint: search.php?s=...).
  Future<List<Meal>> searchMeals(String query) async {
    final uri = Uri.parse(
      '$_baseUrl/search.php',
    ).replace(queryParameters: {'s': query});

    try {
      final response = await _client
          .get(uri)
          .timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        throw MealException(
          'Server mengembalikan kode ${response.statusCode}.',
        );
      }

      final body = jsonDecode(response.body) as Map<String, dynamic>;
      final list = body['meals'] as List<dynamic>?; // null jika tidak ada hasil
      if (list == null) return [];

      return list
          .map((e) => Meal.fromJson(e as Map<String, dynamic>))
          .toList();
    } on TimeoutException {
      throw const MealException('Waktu permintaan habis. Coba lagi.');
    } on http.ClientException {
      throw const MealException('Tidak dapat terhubung. Periksa koneksi internet.');
    } on FormatException {
      throw const MealException('Format data dari server tidak valid.');
    }
  }
}
