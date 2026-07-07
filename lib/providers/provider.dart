import 'package:flutter/material.dart';
import 'package:indiainternproject/models/user_models.dart';
import 'package:indiainternproject/services/api_service.dart';

class UserProvider extends ChangeNotifier {
  List<UserModels> userData = [];
  List<UserModels> allData = [];
  bool isLoading = false;
  String? error;

  List<UserModels> sortAndFilerUsers(List<UserModels> users) {
    users.removeWhere((user) => user.website.trim().isEmpty);
    users.sort((a, b) => a.company.compareTo(b.company));
    return users;
  }

  void searchUsers(String query) {
    if (query.isEmpty) {
      userData = sortAndFilerUsers(userData);
    } else {
      userData = allData
          .where(
            (user) =>
                user.name.toLowerCase().contains(query.toLowerCase()) ||
                user.email.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
      print(query);
    }
    notifyListeners();
  }

  Future<void> addData() async {
    isLoading = true;
    error = null;

    try {
      await Future.delayed(Duration(seconds: 10));
      print(isLoading);
      allData = await ApiService().api();
      userData = List.from(allData);
      userData = sortAndFilerUsers(userData);
    } catch (e) {
      error = e.toString();
    }
    isLoading = false;
    // print(userData.length);
    notifyListeners();
  }
}
