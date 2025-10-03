import 'package:flutter/material.dart';

class CollegesPage extends StatelessWidget {
  final List<Map<String, dynamic>> colleges = [
    {
      "name": "College of Business Administration",
      "programs": [
        "BS in Business Administration",
        "BS in Marketing Management"
      ]
    },
    {
      "name": "College of Entrepreneurship",
      "programs": ["BS in Entrepreneurship"]
    },
    {
      "name": "College of Accountancy",
      "programs": [
        "BS in Accountancy",
        "BS in Management Accounting"
      ]
    },
    {
      "name": "College of Education",
      "programs": [
        "Bachelor of Elementary Education",
        "Bachelor of Secondary Education (English, Math, Science)"
      ]
    },
    {
      "name": "College of Computer Studies",
      "programs": [
        "BS in Information Technology",
        "BS in Computer Science"
      ]
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: colleges.length,
      itemBuilder: (context, index) {
        final college = colleges[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          elevation: 3,
          child: ExpansionTile(
            leading: Icon(Icons.school, color: Colors.red[800]),
            title: Text(
              college["name"],
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black87, // changed from Colors.red[900] for better contrast
              ),
            ),
            children: (college["programs"] as List<String>)
                .map(
                  (program) => ListTile(
                leading: Icon(Icons.arrow_right, color: Colors.red[600]),
                title: Text(program),
              ),
            )
                .toList(),
          ),
        );
      },
    );
  }
}
