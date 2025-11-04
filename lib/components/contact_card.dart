import 'package:flutter/material.dart';

class ContactCard extends StatelessWidget {
  final IconData icon;
  final String text;

  const ContactCard({
    super.key,
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      margin: EdgeInsets.symmetric(vertical: 6, horizontal: 0),
      child: ListTile(
        leading: Icon(icon, color: Colors.deepPurple),
        title: Text(text,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
      ),
    );
  }
}
