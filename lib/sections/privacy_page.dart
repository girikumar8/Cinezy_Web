import 'package:flutter/material.dart';
import 'package:cinezy_web/sections/footer_section.dart';

class PrivacyPage extends StatelessWidget {
  const PrivacyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Privacy Policy',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF111827),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFF8F9FA), Colors.white],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          padding: const EdgeInsets.all(40.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Privacy Policy',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF333333),
                ),
              ),
              const SizedBox(height: 10),
              Container(
                height: 4,
                width: 60,
                color: const Color(0xFFFF6B6B),
              ),
              const SizedBox(height: 20),
              const Text(
                'Last updated: August 2025',
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF666666),
                  fontStyle: FontStyle.italic,
                ),
              ),
              const SizedBox(height: 20),
              _section(
                '1. Information We Collect',
                'We collect information you provide directly to us, such as:\n'
                '• Account registration information (name, email, phone)\n'
                '• Payment information (processed securely by our payment partners)\n'
                '• Order history and preferences\n'
                '• Location data (when you enable location services)',
                const Color(0xFF667EEA),
              ),
              _section(
                '2. How We Use Your Information',
                'We use your information to:\n'
                '• Process your orders and payments\n'
                '• Provide customer support\n'
                '• Send you service-related communications\n'
                '• Improve our services and user experience',
                const Color(0xFF667EEA),
              ),
              _section(
                '3. Information Sharing',
                'We do not sell, trade, or rent your personal information to third parties. We may share information with:\n'
                '• Cinema partners to fulfill your orders\n'
                '• Payment processors to handle transactions\n'
                '• Service providers who assist in our operations',
                const Color(0xFF667EEA),
              ),
              _section(
                '4. Data Security',
                'We implement appropriate security measures to protect your personal information against unauthorized access, alteration, disclosure, or destruction.',
                const Color(0xFF667EEA),
              ),
              _section(
                '5. Your Rights',
                'You have the right to:\n'
                '• Access and update your personal information\n'
                '• Delete your account and associated data\n'
                '• Opt-out of marketing communications\n'
                '• Request a copy of your data',
                const Color(0xFF667EEA),
              ),
              _section(
                '6. Contact Us',
                'For privacy-related questions, please contact us at: giridhar9133@gmail.com',
                const Color(0xFF667EEA),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const FooterSection(),
    );
  }

  Widget _section(String title, String content, Color accentColor) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: accentColor,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            content,
            style: const TextStyle(
              fontSize: 16,
              height: 1.5,
              color: Color(0xFF333333),
            ),
          ),
        ],
      ),
    );
  }
}