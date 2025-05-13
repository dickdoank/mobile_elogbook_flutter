




import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final Color primaryBlue = const Color(0xFF014A8F);

  Widget buildTextField(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        TextFormField(
          initialValue: value,
          readOnly: true,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.grey[100],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('PROFIL', style: TextStyle(fontWeight: FontWeight.bold,fontSize:16)),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            // Replace with actual navigation logic
            Navigator.pop(context);
          },
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.help_outline),
            onPressed: () {
              // Help button action
            },
          ),
        ],
        backgroundColor: Color(0xFF003C91), // dark blue background
      ),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.only(bottom: 15),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: primaryBlue,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                    ],
                  ),
                  const SizedBox(height: 12),
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: AssetImage('assets/avatar.jpg'), // Replace with actual image
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Reno Pino Putra',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  Text(
                    'PPDS Urologi',
                    style: TextStyle(color: Colors.white),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: Column(
                  children: [
                    buildTextField('Academic Status:', 'Aktif'),
                    buildTextField('Hospital:', 'Universitas Indonesia'),
                    buildTextField('Faculty Name:', 'Dokter'),
                    buildTextField('Stase:', 'Onkology'),
                    buildTextField('Student ID Number:', '2022400890017189'),
                    buildTextField('Year of Enrollment:', '2022040089'),
                    buildTextField('Name:', 'Reno Pino Putra'),
                    buildTextField('Specialist:', 'Urologi'),
                    buildTextField('Date of Birth:', 'Depok, 30 Februari 1985'),
                    buildTextField('Gender:', 'Pria'),
                    buildTextField('Address:', 'Jl. Green Garden Kedoya - Jakarta Barat'),
                    buildTextField('Email:', 'renopinoputra@ui.ac.id'),
                    buildTextField('Phone Number:', '+62 81288137369'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}