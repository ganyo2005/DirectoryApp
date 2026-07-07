import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:indiainternproject/models/user_models.dart';
import 'package:indiainternproject/providers/provider.dart';
import 'package:provider/provider.dart';

class ApiService {
  Future<List<UserModels>> api() async {
    try {
      final response = await http.get(
        Uri.parse("https://jsonplaceholder.typicode.com/users"),
      );

      print(response.statusCode);
      final List<dynamic> res = jsonDecode(response.body);
      print(res);

      return res.map((e) => UserModels.fromJson(e)).toList();
    } catch (e) {
      throw 'Bad Connection';
    }
  }
}
