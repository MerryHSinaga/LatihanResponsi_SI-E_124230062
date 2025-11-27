import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/item.dart';

class ApiService {
  Future<List<Item>> fetchData(String menu) async {
    final url = "https://api.spaceflightnewsapi.net/v4/$menu/";
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final jsonBody = jsonDecode(response.body);
      List results = jsonBody['results'];
      return results.map((e) => Item.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load data");
    }
  }

  Future<Item> fetchDetail(String menu, int id) async {
    final url = "https://api.spaceflightnewsapi.net/v4/$menu/$id/";
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      return Item.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to load detail");
    }
  }
}
