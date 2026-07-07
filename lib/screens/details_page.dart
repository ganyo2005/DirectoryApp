import 'package:flutter/material.dart';
import 'package:indiainternproject/utils/palette.dart';

class DetailsPage extends StatelessWidget {
  final String name, username, phone, website, companyName, address, email;

  const DetailsPage({
    super.key,
    required this.name,
    required this.username,
    required this.phone,
    required this.website,
    required this.companyName,
    required this.address,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Palette().primaryColor,
        foregroundColor: Palette().cardColor,

        title: Text(
          "User Details",
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
      ),
      body: Container(
        margin: EdgeInsets.all(25),
        padding: EdgeInsets.all(25),
        width: double.infinity,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.08),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
          borderRadius: BorderRadius.all(Radius.circular(20)),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              CircleAvatar(
                radius: 55,
                backgroundColor: Palette().primaryColor.withOpacity(.15),
                child: const Icon(
                  Icons.person,
                  size: 70,
                  color: Color(0xFF2563EB),
                ),
              ),
              Divider(color: Palette().dividerColor, thickness: 5),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 25,
                children: [
                  Text('name: $name', style: TextStyle(fontSize: 20)),
                  Divider(color: Palette().dividerColor, thickness: 5),
                  Text('Username: $username', style: TextStyle(fontSize: 20)),
                  Divider(color: Palette().dividerColor, thickness: 5),
                  Text('Email: $email', style: TextStyle(fontSize: 20)),
                  Divider(color: Palette().dividerColor, thickness: 5),
                  Text('Phone: $phone', style: TextStyle(fontSize: 20)),
                  Divider(color: Palette().dividerColor, thickness: 5),
                  Text('Website: $website', style: TextStyle(fontSize: 20)),
                  Divider(color: Palette().dividerColor, thickness: 5),
                  Text(
                    'Company Name: $companyName',
                    style: TextStyle(fontSize: 20),
                  ),
                  Divider(color: Palette().dividerColor, thickness: 5),
                  Text('Address: $address', style: TextStyle(fontSize: 20)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
