import 'package:flutter/material.dart';
import 'package:project_1/components/contact_card.dart';
import 'about_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Profile"),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.purple, Colors.blue],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        elevation: 6,
        centerTitle: true,
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blueAccent,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AboutScreen()),
          );
        },
        child: Icon(Icons.info_outline),
      ),

      body: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 35),

              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.deepPurpleAccent.withOpacity(0.4),
                      blurRadius: 25,
                      spreadRadius: 3,
                    ),
                  ],
                ),
                child: CircleAvatar(
                  radius: 70,
                  backgroundImage: AssetImage("assets/sh.jpg"),
                ),
              ),

              SizedBox(height: 18),

              Text(
                "Shazia",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),

              Text(
                "Flutter Developer",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.blueGrey,
                ),
              ),

              SizedBox(height: 12),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: Text(
                  "Passionate about creating beautiful, fast and user-friendly mobile apps using Flutter.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 15, color: Colors.black87),
                ),
              ),

              SizedBox(height: 20),

              ContactCard(icon: Icons.email, text: "shazia222@gmail.com"),
              ContactCard(icon: Icons.phone, text: "+92 300 0000000"),
              ContactCard(
                icon: Icons.location_on,
                text: "Gilgit-Baltistan, Pakistan",
              ),

              SizedBox(height: 25),

              Text(
                "Connect with me",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 19,
                  color: Colors.deepPurple,
                ),
              ),

              SizedBox(height: 12),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: Icon(Icons.link),
                    color: Colors.blue,
                    iconSize: 32,
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: Icon(Icons.code),
                    color: Colors.black87,
                    iconSize: 32,
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: Icon(Icons.message),
                    color: Colors.lightBlue,
                    iconSize: 32,
                    onPressed: () {},
                  ),
                ],
              ),

              SizedBox(height: 35),
            ],
          ),
        ),
      ),
    );
  }
}
