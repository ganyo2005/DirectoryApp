import 'package:flutter/material.dart';
import 'package:indiainternproject/providers/provider.dart';
import 'package:indiainternproject/screens/details_page.dart';
import 'package:indiainternproject/services/api_service.dart';
import 'package:provider/provider.dart';

class DetailpageButton extends StatefulWidget {
  final VoidCallback onPressed;
  const DetailpageButton({super.key, required this.onPressed});

  @override
  State<DetailpageButton> createState() => _DetailpageButtonState();
}

class _DetailpageButtonState extends State<DetailpageButton> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<UserProvider>().addData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final data = Provider.of<UserProvider>(context, listen: false);

    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xFF2563EB),
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
      onPressed: () {
        widget.onPressed();
      },
      child: Text("View Details"),
    );
  }
}
