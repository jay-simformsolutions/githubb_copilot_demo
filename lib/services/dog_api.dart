import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/dog_image.dart';

class DogApi {
  static const _base = 'https://dog.ceo/api';

  Future<DogImage> fetchRandomImage() async {
    final uri = Uri.parse('$_base/breeds/image/random');
    final res = await http.get(uri);
    if (res.statusCode != 200) {
      throw Exception('Failed to fetch dog image (${res.statusCode})');
    }
    final Map<String, dynamic> json = jsonDecode(res.body);
    return DogImage.fromJson(json);
  }
}
