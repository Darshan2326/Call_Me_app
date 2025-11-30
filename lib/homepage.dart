import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class UserListScreen extends StatefulWidget {
  @override
  _UserListScreenState createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  List<User> users = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchUsers();
  }

  Future<void> fetchUsers() async {
    try {
      final response = await http.get(Uri.parse('http://192.168.0.101:5000/api/users'));
      if (response.statusCode == 200) {
        final List<dynamic> userJson = jsonDecode(response.body);
        setState(() {
          users = userJson.map((json) => User.fromJson(json)).toList();
          isLoading = false;
        });
      } else {
        throw Exception('Failed to load users');
      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('User List'),
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : RefreshIndicator(
        onRefresh: fetchUsers, // Refresh list when swiped down
        child: ListView.builder(
          itemCount: users.length,
          itemBuilder: (context, index) {
            final user = users[index];
            return ListTile(
              leading: GestureDetector(
                onTap: () {
                  // Navigate to full screen image view
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ImageViewScreen(
                        imageUrl: user.selfie.isNotEmpty
                            ? 'http://192.168.0.101:5000/${user.selfie}'
                            : 'assets/default_profile.png',
                      ),
                    ),
                  );
                },
                child: Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.circular(8),
                    image: DecorationImage(
                      image: user.selfie.isNotEmpty
                          ? NetworkImage('http://192.168.0.101:5000/${user.selfie}')
                          : AssetImage('assets/default_profile.png') as ImageProvider,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              title: Text('${user.firstName} ${user.lastName}'),
              subtitle: Text('Age: ${user.age}'),
            );
          },
        ),
      ),
    );
  }
}

class User {
  final String firstName;
  final String lastName;
  final int age;
  final String selfie;

  User({required this.firstName, required this.lastName, required this.age, required this.selfie});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      firstName: json['firstName'],
      lastName: json['lastName'],
      age: json['age'],
      selfie: json['selfie'] ?? '',
    );
  }
}

// Screen to display the full-size image
class ImageViewScreen extends StatelessWidget {
  final String imageUrl;

  ImageViewScreen({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: Image.network(
          imageUrl,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            return Image.asset('assets/img.png', fit: BoxFit.contain);
            // return Text("Empty");
          },
        ),
      ),
    );
  }
}
