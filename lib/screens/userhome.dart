import 'package:flutter/material.dart';
import 'package:indiainternproject/providers/provider.dart';
import 'package:indiainternproject/screens/details_page.dart';
import 'package:indiainternproject/widgets/userCard.dart';
import 'package:provider/provider.dart';

class Userhome extends StatefulWidget {
  const Userhome({super.key});

  @override
  State<Userhome> createState() => _UserhomeState();
}

class _UserhomeState extends State<Userhome> {
  initState() {
    super.initState();
    Future.microtask(() {
      context.read<UserProvider>().addData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final data = Provider.of<UserProvider>(context, listen: true);

    return Scaffold(
      appBar: AppBar(
        title: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(.05),
                    blurRadius: 20,
                  ),
                ],
              ),
              child: TextField(
                decoration: const InputDecoration(
                  hintText: "Search User",
                  prefixIcon: Icon(Icons.search),
                  suffixIcon: Icon(Icons.tune),
                  border: InputBorder.none,
                ),
                onChanged: (value) {
                  context.read<UserProvider>().searchUsers(value);
                },
              ),
            ),
          ],
        ),
      ),
      body: data.isLoading == true
          ? Container(
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(.05),
                    blurRadius: 20,
                  ),
                ],
              ),
              child: Column(
                children: [Center(child: CircularProgressIndicator())],
              ),
            )
          : data.error != null
          ? Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(.05),
                    blurRadius: 20,
                  ),
                ],
              ),
              child: Text(
                data.error.toString(),
                style: TextStyle(color: Colors.red),
              ),
            )
          : ListView.builder(
              itemCount: data.userData.length, // Replace with actual data count
              itemBuilder: (context, index) {
                return Usercard(
                  name: data.userData[index].name,
                  phoneNumber: data.userData[index].phone,
                  email: data.userData[index].email,
                  companyName: data.userData[index].company,
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => DetailsPage(
                          name: data.userData[index].name,
                          phone: data.userData[index].phone,
                          companyName: data.userData[index].company,
                          website: data.userData[index].website,
                          address: data.userData[index].address,
                          username: data.userData[index].username,
                          email: data.userData[index].email,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}
