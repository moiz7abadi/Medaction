import 'package:flutter/material.dart';
import 'package:project/screens/login_screen.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  bool _remindersEnabled = true;
  bool _isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 225, 224, 238),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 187, 177, 253),
        title: const Text(
          'Settings',
          style: TextStyle(
            fontFamily: 'PoetsenOne',
            fontSize: 24,
            color: Color.fromARGB(255, 0, 0, 0),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildSettingItem(
              icon: Icons.notifications,
              title: 'Enable Reminders',
              trailing: Switch(
                value: _remindersEnabled,
                onChanged: (value) {
                  setState(() {
                    _remindersEnabled = value;
                  });
                },
              ),
            ),
            const SizedBox(height: 10),
            _buildSettingItem(
              icon: Icons.brightness_4,
              title: 'Dark Mode',
              trailing: Switch(
                value: _isDarkMode,
                onChanged: (value) {
                  setState(() {
                    _isDarkMode = value;
                  });
                },
              ),
            ),
            const SizedBox(height: 10),
            _buildSettingItem(
              icon: Icons.access_time,
              title: 'Set Reminder Time',
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                );
              },
            ),
            const SizedBox(
              height: 10,
            ),
            _buildSettingItem(
              icon: Icons.exit_to_app,
              title: 'Logout',
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                );
              },
            ),
            const Divider(
              endIndent: 30,
              indent: 30,
              thickness: 1.5,
              color: Color.fromARGB(255, 126, 123, 123),
            ),
            const SizedBox(
              height: 40,
            ),
            _buildSettingItem(
              icon: Icons.info,
              title: 'About the App',
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text("About the App"),
                    content: const Text(
                        "This is a medication reminder app built with Abadi & Walaa # our project #"
                        "with ablity to enter your medical records "),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: const Text('Close'),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return ListTile(
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
      leading: Container(
        decoration: const BoxDecoration(
          color: Color.fromARGB(255, 244, 152, 172),
          shape: BoxShape.circle,
        ),
        padding: const EdgeInsets.all(8.0),
        child: Icon(
          icon,
          color: Colors.white,
        ),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontFamily: 'PoetsenOne',
          fontSize: 18,
          color: Color.fromARGB(255, 50, 50, 50),
        ),
      ),
      trailing: trailing,
      onTap: onTap,
      tileColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
    );
  }
}
