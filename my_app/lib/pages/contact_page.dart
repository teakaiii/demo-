import 'package:flutter/material.dart';

class ContactPage extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController msgCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Contact Us",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.red[900],
            ),
          ),
          SizedBox(height: 16),
          Text("📍 Address: 123 GRC St., Quezon City, Philippines"),
          Text("📞 Phone: (02) 123-4567"),
          Text("📧 Email: info@grc.edu.ph"),
          SizedBox(height: 20),

          // Contact Form
          Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: nameCtrl,
                  decoration: InputDecoration(labelText: "Your Name"),
                  validator: (value) =>
                  value!.isEmpty ? "Please enter your name" : null,
                ),
                TextFormField(
                  controller: emailCtrl,
                  decoration: InputDecoration(labelText: "Your Email"),
                  validator: (value) =>
                  value!.isEmpty ? "Please enter your email" : null,
                ),
                TextFormField(
                  controller: msgCtrl,
                  decoration: InputDecoration(labelText: "Your Message"),
                  maxLines: 4,
                  validator: (value) =>
                  value!.isEmpty ? "Please enter a message" : null,
                ),
                SizedBox(height: 16),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red[800],
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Message sent! Thank you.")),
                      );
                      nameCtrl.clear();
                      emailCtrl.clear();
                      msgCtrl.clear();
                    }
                  },
                  child: Text("Send"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
