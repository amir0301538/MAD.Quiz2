import 'package:flutter/material.dart';

void main() {
  runApp(ProfileApp());
}

class ProfileApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Profile App",
      home: ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatefulWidget {
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final TextEditingController _controller = TextEditingController();
  String _validationMessage = '';

  @override
  Widget build(BuildContext context) {
    // Detect current screen orientation
    var orientation = MediaQuery.of(context).orientation == Orientation.portrait
        ? "Portrait"
        : "Landscape";

    return Scaffold(
      appBar: AppBar(
        title: Text("Profile Screen"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Profile picture (use Image.asset or Icon)
                CircleAvatar(
                  radius: 60,
                  backgroundImage: AssetImage('assets/images/profile.jpg'),
                ),

                SizedBox(height: 20),

                // RichText with name and email
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: "Muhammad Aamir\n",
                        style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.black),
                      ),
                      TextSpan(
                        text: "m.aamir@example.com",
                        style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 20),

                // Row with two buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Elevated Button Pressed")),
                        );
                      },
                      child: Text("Follow"),
                    ),
                    SizedBox(width: 10),
                    TextButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Text Button Pressed")),
                        );
                      },
                      child: Text("Message"),
                    ),
                  ],
                ),

                SizedBox(height: 20),

                // Container with background color and padding
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.lightBlueAccent.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    "Hello! I'm Muhammad Aamir, a passionate Flutter developer who loves building clean and simple apps.",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16),
                  ),
                ),

                SizedBox(height: 20),

                // TextField with validation
                TextField(
                  controller: _controller,
                  decoration: InputDecoration(
                    labelText: "Edit Username",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      if (_controller.text.trim().isEmpty) {
                        _validationMessage = "Username cannot be empty!";
                      } else {
                        _validationMessage = "Username updated successfully!";
                      }
                    });
                  },
                  child: Text("Update"),
                ),
                SizedBox(height: 8),
                Text(
                  _validationMessage,
                  style: TextStyle(
                    color: _validationMessage.contains("empty")
                        ? Colors.red
                        : Colors.green,
                  ),
                ),

                SizedBox(height: 30),

                // Orientation info
                Text(
                  "Current Orientation: $orientation",
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.blueAccent),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
