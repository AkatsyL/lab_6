import 'dart:convert';
import 'package:http/http.dart' as http;
import 'photo_model.dart';

class ApiService {
  static const String _baseUrl = 'https://api.nasa.gov/mars-photos/api/v1/rovers';
  static const String _apiKey = 'eQnprvXukgfNomTanZiHT1DqLApcABzFjI350dyZ';

  Future<List<Photo>> fetchPhotos({String rover = 'curiosity', int sol = 150}) async {
    final url = Uri.parse('$_baseUrl/$rover/photos?sol=$sol&api_key=$_apiKey');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List photosJson = jsonDecode(response.body)['photos'];
      return photosJson.map((json) => Photo.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load photos');
    }
  }
}
