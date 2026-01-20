import 'package:flutter/material.dart';
import 'package:cinezy_web/sections/footer_section.dart';

class TermsPage extends StatelessWidget {
  const TermsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Terms & Conditions',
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
                'Terms & Conditions',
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
                '1. Acceptance of Terms',
                'By downloading, installing, or using the Cinezy mobile application, you agree to be bound by these Terms and Conditions. If you do not agree to these terms, please do not use our service.',
                const Color(0xFF667EEA),
              ),
              _section(
                '2. Service Description',
                'Cinezy provides a mobile platform that allows users to:\n'
                '• Order snacks and beverages for delivery to cinema seats\n'
                '• Pay for cinema parking through the app\n'
                '• Access cinema-related services and information',
                const Color(0xFF667EEA),
              ),
              _section(
                '3. User Accounts',
                'You must create an account to use our services. You are responsible for maintaining the confidentiality of your account credentials and for all activities that occur under your account.',
                const Color(0xFF667EEA),
              ),
              _section(
                '4. Payment Terms',
                'All payments are processed securely through our payment partners. Prices are subject to change without notice. Refunds are available according to our refund policy.',
                const Color(0xFF667EEA),
              ),
              _section(
                '5. User Conduct',
                'Users agree not to:\n'
                '• Use the service for any illegal or unauthorized purpose\n'
                '• Interfere with or disrupt the service\n'
                '• Attempt to gain unauthorized access to our systems',
                const Color(0xFF667EEA),
              ),
              _section(
                '6. Limitation of Liability',
                'Cinezy shall not be liable for any indirect, incidental, special, or consequential damages arising from your use of the service.',
                const Color(0xFF667EEA),
              ),
              _section(
                '7. Contact Information',
                'For questions about these Terms & Conditions, please contact us at: giridhar9133@gmail.com',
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