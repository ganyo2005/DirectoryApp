import 'package:flutter/material.dart';
import 'package:indiainternproject/widgets/detail_button.dart';

class Usercard extends StatelessWidget {
  final String name;
  final String phoneNumber;
  final String email;
  final String companyName;
  final VoidCallback onPressed;
  const Usercard({
    super.key,
    required this.name,
    required this.phoneNumber,
    required this.email,
    required this.companyName,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(70)),
      height: 350,
      width: double.infinity,
      child: Card(
        child: Container(
          padding: EdgeInsets.all(10),
          margin: EdgeInsets.fromLTRB(15, 0, 0, 0),
          child: Column(
            spacing: 40,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Name: $name',
                style: TextStyle(
                  color: Colors.blueGrey,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                "Phone Number: $phoneNumber",
                style: TextStyle(
                  color: Colors.blueGrey,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                "Email: $email",
                style: TextStyle(
                  color: Colors.blueGrey,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                "Company Name: $companyName",
                style: TextStyle(
                  color: Colors.blueGrey,
                  fontWeight: FontWeight.w500,
                ),
              ),
              DetailpageButton(onPressed: onPressed),
            ],
          ),
        ),
      ),
    );
  }
}
