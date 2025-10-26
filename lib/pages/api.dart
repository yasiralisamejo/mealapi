import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ApiPage extends StatefulWidget {
  const ApiPage({super.key});

  @override
  State<ApiPage> createState() => _ApiPageState();
}

class _ApiPageState extends State<ApiPage> {
  getUser() async {
    var users = [];
    var response = await http.get(
      Uri.https('jsonplaceholder.typicode.com', 'users'),
    );
    var jsonData = jsonDecode(response.body);
    for (var i in jsonData) {
      UserModel user = UserModel(
        name: i["name"],
        username: i["username"],
        email: i["email"],
      );
      users.add(user);
    }
    print(jsonData);
    print(users);
    return users;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: getUser(),
        builder: (contex, AsyncSnapshot snapshot) {
          if (snapshot.hasData == null || snapshot.data == null) {
            return Center(child: CircularProgressIndicator());
          } else {
            return ListView.builder(
              itemCount: snapshot.data.length,
              itemBuilder: (contex, index) {
                return Container(
                  margin: EdgeInsets.all(12.0),
                  decoration: BoxDecoration(
                    color: Colors.blueGrey,

                    borderRadius: BorderRadius.circular(16.0),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.orangeAccent,
                        offset: Offset(0, 8),
                        blurRadius: 4.0,
                      ),
                    ],
                  ),
                  child: ListTile(
                    contentPadding: EdgeInsets.all(12.0),
                    title: Text(snapshot.data[index].name),
                    subtitle: Text(snapshot.data[index].username),
                    trailing: Text(snapshot.data[index].email),
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}

class UserModel {
  final String name;
  final String username;
  final String email;

  UserModel({required this.name, required this.username, required this.email});
}
