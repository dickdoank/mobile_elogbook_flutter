import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(
  home: EditProfileScreen(),
  debugShowCheckedModeBanner: false,
));

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});


  @override
  _EditProfileScreenState createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final Color primaryBlue = const Color(0xFF014A8F);
  final TextEditingController _nameController =
  TextEditingController(text: 'Husin Albatek Bin H. Roup');
  final TextEditingController _addressController =
  TextEditingController(text: 'Jl. Green Garden Kedoya - Jakarta Barat');
  final TextEditingController _emailController =
  TextEditingController(text: 'husinalbatek@ui.ac.id');
  final TextEditingController _phoneController =
  TextEditingController(text: '+62 81288137369');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('EDIT PROFIL', style: TextStyle(fontWeight: FontWeight.bold,fontSize:16)),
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
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.only(bottom: 24),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: primaryBlue,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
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
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  buildTextField('Name', _nameController),
                  buildTextField('Address', _addressController),
                  buildTextField('Email', _emailController),
                  buildTextField('Phone Number', _phoneController),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      // Handle Edit action
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF003C91),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                    ),
                    child: Text('Edit'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildTextField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('$label:', style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 5),
          TextField(
            controller: controller,
            decoration: InputDecoration(
              filled: true,
              fillColor: Color(0xFFF5FAFF),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: Colors.blue.shade100),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


/*
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profile'),
        backgroundColor: const Color(0xFF084287),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Nama',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF084287),
              ),
              onPressed: () {
                // Simpan data profile (bisa ditambahkan logika penyimpanan di sini)
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Profile berhasil disimpan')),
                );
              },
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }
}
*/
