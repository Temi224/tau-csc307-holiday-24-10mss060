import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const StudentApp());
}

class StudentApp extends StatefulWidget {
  const StudentApp({super.key});

  @override
  State<StudentApp> createState() => _StudentAppState();
}


class ContactCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final String url;

  const ContactCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    required this.url,
  });

  Future<void> openContact() async {
    final uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: CircleAvatar(
          child: Icon(icon),
        ),
        title: Text(title),
        subtitle: Text(value),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: openContact,
      ),
    );
  }
}


class _StudentAppState extends State<StudentApp> {
  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Digital ID',

      themeMode: isDarkMode
          ? ThemeMode.dark
          : ThemeMode.light,

      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.light,
      ),

      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.dark,
      ),

      home: StudentProfileScreen(
        isDarkMode: isDarkMode,
        onThemeChanged: (value) {
          setState(() {
            isDarkMode = value;
          });
        },
      ),
    );
  }
}


class StudentProfileScreen extends StatelessWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const StudentProfileScreen({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Digital ID'),
        actions: [
          Icon(
            isDarkMode ? Icons.dark_mode : Icons.light_mode,
          ),
          Switch(
            value: isDarkMode,
            onChanged: onThemeChanged,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 55,
                  backgroundColor: Colors.indigo.shade100,
                  backgroundImage: const AssetImage(
                    'assets/images/mikun.jpeg',
                  ),
                ),

                const SizedBox(height: 16),

                const Text(
                  'Isaac Ayomikun',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  '23/SEN/001',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Software Engineering | 300 Level',
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 16),

                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      'Building maintainable web and mobile software '
                      'with Flutter, TypeScript, and Laravel. '
                      'Focused on clean architecture and UX.',
                      textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    ),
  ),

            const SizedBox(height: 24),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Academic Information',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 12),

            const Card(
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.badge),
                    title: Text('Matriculation Number'),
                    subtitle: Text('23/SEN/001'),
                  ),
                  Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.school),
                    title: Text('Department'),
                    subtitle: Text('Software Engineering'),
                  ),
                  Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.layers),
                    title: Text('Academic Level'),
                    subtitle: Text('300 Level'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Contact Information',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 12),

            const ContactCard(
              icon: Icons.email,
              title: 'Email',
              value: 'isaac.ayomikun@st.tau.edu.ng',
              url: 'mailto:isaac.ayomikun@st.tau.edu.ng',
            ),

            const ContactCard(
              icon: Icons.phone,
              title: 'Phone',
              value: '+234 904 191 2565',
              url: 'tel:+2349041912565',
            ),

            const ContactCard(
              icon: Icons.code,
              title: 'GitHub',
              value: 'Temi224',
              url: 'https://github.com/',
            ),
          ],
        )
      ),
    );
  }
}