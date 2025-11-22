import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/crypto.dart';

class ApiService {
  static const String _url = "https://api.coinlore.net/api/tickers/";

  Future<List<Crypto>> fetchCryptos() async {
    try {
      final resp = await http.get(Uri.parse(_url));
      if (resp.statusCode != 200) {
        throw Exception('HTTP ${resp.statusCode}');
      }
      final Map<String, dynamic> jsonBody = jsonDecode(resp.body);
      final List<dynamic> list = jsonBody['data'] ?? [];
      return list.map((e) => Crypto.fromJson(e as Map<String, dynamic>)).toList();
    } catch (e) {
      // forward the error up so UI can react
      rethrow;
    }
  }
}
