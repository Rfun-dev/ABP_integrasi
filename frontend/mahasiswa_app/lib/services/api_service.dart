import 'dart:convert';
import 'dart:async';
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:http/http.dart' as http;
import '../models/mahasiswa.dart';

class ApiService {
  static String get baseUrl {
    if (kIsWeb) return 'http://localhost:8000/api';
    if (Platform.isAndroid) return 'http://10.0.2.2:8000/api';
    return 'http://localhost:8000/api';
  }
  static const Duration _timeout = Duration(seconds: 10);

  final Map<String, String> _headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  void setToken(String token) {
    _headers['Authorization'] = 'Bearer $token';
  }

  void clearToken() {
    _headers.remove('Authorization');
  }

  Future<List<Mahasiswa>> getAllMahasiswa() async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl/mahasiswa'), headers: _headers)
          .timeout(_timeout);

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body)['data'];
        return data.map((json) => Mahasiswa.fromJson(json)).toList();
      }
      throw Exception('Gagal mengambil data mahasiswa (${response.statusCode})');
    } on TimeoutException {
      throw Exception('Koneksi timeout. Pastikan server Laravel aktif.');
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Gagal terhubung ke server. Periksa koneksi internet Anda.');
    }
  }

  Future<List<Mahasiswa>> searchMahasiswa(String nama) async {
    try {
      final uri = Uri.parse('$baseUrl/mahasiswa/search').replace(
        queryParameters: {'nama': nama},
      );
      final response = await http
          .get(uri, headers: _headers)
          .timeout(_timeout);

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body)['data'];
        return data.map((json) => Mahasiswa.fromJson(json)).toList();
      }
      throw Exception('Gagal mencari data mahasiswa (${response.statusCode})');
    } on TimeoutException {
      throw Exception('Koneksi timeout. Pastikan server Laravel aktif.');
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Gagal terhubung ke server. Periksa koneksi internet Anda.');
    }
  }

  Future<Mahasiswa> createMahasiswa(Mahasiswa mahasiswa) async {
    try {
      final response = await http
          .post(
            Uri.parse('$baseUrl/mahasiswa'),
            headers: _headers,
            body: jsonEncode(mahasiswa.toJson()),
          )
          .timeout(_timeout);

      if (response.statusCode == 201) {
        return Mahasiswa.fromJson(jsonDecode(response.body)['data']);
      }
      final body = jsonDecode(response.body);
      final msg = body['message'] ?? 'Gagal menambah mahasiswa';
      throw Exception(msg);
    } on TimeoutException {
      throw Exception('Koneksi timeout. Pastikan server Laravel aktif.');
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Gagal terhubung ke server. Periksa koneksi internet Anda.');
    }
  }

  Future<Mahasiswa> updateMahasiswa(Mahasiswa mahasiswa) async {
    try {
      final response = await http
          .put(
            Uri.parse('$baseUrl/mahasiswa/${mahasiswa.id}'),
            headers: _headers,
            body: jsonEncode(mahasiswa.toJson()),
          )
          .timeout(_timeout);

      if (response.statusCode == 200) {
        return Mahasiswa.fromJson(jsonDecode(response.body)['data']);
      }
      final body = jsonDecode(response.body);
      final msg = body['message'] ?? 'Gagal mengupdate mahasiswa';
      throw Exception(msg);
    } on TimeoutException {
      throw Exception('Koneksi timeout. Pastikan server Laravel aktif.');
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Gagal terhubung ke server. Periksa koneksi internet Anda.');
    }
  }

  Future<void> deleteMahasiswa(int id) async {
    try {
      final response = await http
          .delete(Uri.parse('$baseUrl/mahasiswa/$id'), headers: _headers)
          .timeout(_timeout);

      if (response.statusCode != 200) {
        throw Exception('Gagal menghapus mahasiswa (${response.statusCode})');
      }
    } on TimeoutException {
      throw Exception('Koneksi timeout. Pastikan server Laravel aktif.');
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Gagal terhubung ke server. Periksa koneksi internet Anda.');
    }
  }
}
