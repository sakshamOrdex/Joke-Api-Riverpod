import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

final futureProvider = FutureProvider<Data>((ref) async {
  try {
    final response = await http.get(
      Uri.parse("https://official-joke-api.appspot.com/random_joke"),
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return Data.fromJson(data);
    }else{
      throw "Something went error";
    }
  } catch (e) {
    rethrow;
  }
});

class Data {
  final String setup;
  final String punchline;
  Data({required this.setup, required this.punchline});

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(setup: json['setup'], punchline: json['punchline']);
  }
}
