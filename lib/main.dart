import 'package:flutter/material.dart';
import 'package:indiainternproject/providers/provider.dart';
import 'package:indiainternproject/screens/details_page.dart';
import 'package:indiainternproject/widgets/detail_button.dart';
import 'package:indiainternproject/screens/userhome.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => UserProvider(),

      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Userhome(),
        color: Color(0xFF2563EB),
      ),
    );
  }
}
