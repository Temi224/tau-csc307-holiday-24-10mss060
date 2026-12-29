
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() => runApp(const StudentApp());

class StudentApp extends StatefulWidget {
  const StudentApp({super.key});

  @override
  State<StudentApp> createState() => _StudentAppState();
}

class _StudentAppState extends State<StudentApp> {
  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Digital ID',
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
        brightness: Brightness.dark,
      ),
      home: StudentProfileScreen(
        isDarkMode: isDarkMode,
        onThemeChanged: (value) {
          setState(() => isDarkMode = value);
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
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Student Digital ID',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        actions: [
          Icon(
            isDarkMode ? Icons.dark_mode : Icons.light_mode,
            size: 20,
          ),
          Switch(
            value: isDarkMode,
            onChanged: onThemeChanged,
          ),
          const SizedBox(width: 8),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Student Profile Card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF1565C0),
                        Color(0xFF42A5F5),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 55,
                        backgroundColor: Colors.white,
                        child: ClipOval(
                          child: Image.asset(
                            'assets/images/mikun.jpeg',
                            width: 110,
                            height: 110,
                            fit: BoxFit.cover,
                            alignment: const Alignment(0, -0.5),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      const Text(
                        'Isaac Ayomikun',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 6),

                      const Text(
                        '24/10MSS060',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),

                      const SizedBox(height: 20),

                      const Row(
                        children: [
                          Expanded(
                            child: _ProfileDetail(
                              label: 'Department',
                              value: 'Software Engineering',
                            ),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: _ProfileDetail(
                              label: 'Level',
                              value: '300 Level',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // About Section
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'About',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          'Building web and mobile applications with '
                          'Flutter and Laravel, with an '
                          'interest in clean architecture and user experience.',
                          style: TextStyle(
                            height: 1.5,
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Contact Information
                const Text(
                  'Contact Information',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                const ContactCard(
                  icon: Icons.email_outlined,
                  title: 'Email',
                  value: 'isaac.ayomikun@st.tau.edu.ng',
                  url: 'mailto:isaac.ayomikun@st.tau.edu.ng',
                ),

                const ContactCard(
                  icon: Icons.phone_outlined,
                  title: 'Phone',
                  value: '+234 904 191 2565',
                  url: 'tel:+2349041912565',
                ),

                const ContactCard(
                  icon: Icons.code,
                  title: 'GitHub',
                  value: '@Temi224',
                  url: 'https://github.com/Temi224',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Profile Details
class _ProfileDetail extends StatelessWidget {
  final String label;
  final String value;

  const _ProfileDetail({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 12,
          ),
        ),

        const SizedBox(height: 5),

        Text(
          value,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

// Contact Information Card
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

  Future<void> _openContact(BuildContext context) async {
    final launched = await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.externalApplication,
    );

    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not open $title'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(
          icon,
          color: colors.primary,
        ),
        title: Text(title),
        subtitle: Text(value),
        trailing: const Icon(
          Icons.open_in_new,
          size: 18,
        ),
        onTap: () => _openContact(context),
      ),
    );
  }
}
