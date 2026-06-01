import 'dart:convert';
import 'package:http/http.dart' as http;

class JokeService {
  Future<Map<String, dynamic>> getJoke() async {
    final response = await http.get(
      Uri.parse(
        'https://official-joke-api.appspot.com/random_joke',
      ),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return {
        "setup": data['setup'],
        "punchline": data['punchline'],
      };
    } else {
      throw Exception("Failed to load joke");
    }
  }
}