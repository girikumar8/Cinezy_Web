import 'package:flutter/material.dart';
import '../utils/fade_in_scroll.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return FadeInOnScroll(
      child: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF111827), Color(0xFF1A2A44)], // Subtle gradient
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 60),
        child: Card(
          elevation: 10,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          color: Colors.black.withOpacity(0.1), // Semi-transparent background
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _animatedLogo(),
                const SizedBox(height: 20),
                const Text(
                  'Making your movie experience seamless with pre-ordered snacks and guaranteed parking.',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                Wrap(
                  spacing: 15,
                  runSpacing: 15,
                  alignment: WrapAlignment.center,
                  children: [
                    _footerLink(context, 'Home', () {}),
                    _footerLink(context, 'About', () {}),
                    _footerLink(context, 'Contact', () {}),
                    _footerLinkWithPopup(context, 'Privacy Policy', _buildPrivacyContent()),
                    _footerLinkWithPopup(context, 'Terms & Conditions', _buildTermsContent()),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _socialIcon(Icons.alternate_email, 'https://twitter.com/cinezy', context),
                    const SizedBox(width: 15),
                    _socialIcon(Icons.camera_alt, 'https://instagram.com/cinezy', context),
                  ],
                ),
                const SizedBox(height: 20),
                const Text(
                  'Contact Info: 📧 giridhar9133@gmail.com | 📞 +91 8142558765',
                  style: TextStyle(
                    color: Colors.white60,
                    fontSize: 14,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                const Text(
                  '© 2025 Cinezy. All rights reserved.',
                  style: TextStyle(
                    color: Colors.white54,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _animatedLogo() {
    return MouseRegion(
      onEnter: (_) => _updateHoverState(true),
      onExit: (_) => _updateHoverState(false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        transform: Matrix4.identity()..scale(_isHovered ? 1.1 : 1.0),
        child: Image.asset(
          'assets/hero_logo.png',
          height: 100,
          width: 100,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _footerLink(BuildContext context, String text, VoidCallback onTap) {
    return MouseRegion(
      onEnter: (_) => _updateHoverState(true),
      onExit: (_) => _updateHoverState(false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: Matrix4.identity()..scale(_isHovered ? 1.1 : 1.0),
        child: GestureDetector(
          onTap: onTap,
          child: Text(
            text,
            style: TextStyle(
              color: _isHovered ? Colors.white : const Color(0xFF667EEA),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  Widget _footerLinkWithPopup(BuildContext context, String title, Widget content) {
    return MouseRegion(
      onEnter: (_) => _updateHoverState(true),
      onExit: (_) => _updateHoverState(false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: Matrix4.identity()..scale(_isHovered ? 1.1 : 1.0),
        child: GestureDetector(
          onTap: () {
            showDialog(
              context: context,
              builder: (context) => Dialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                elevation: 8,
                backgroundColor: Colors.white,
                child: Container(
                  padding: const EdgeInsets.all(20),
                  constraints: const BoxConstraints(maxWidth: 600, maxHeight: 700),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            title,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF333333),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.close, color: Color(0xFF666666)),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      Expanded(
                        child: SingleChildScrollView(
                          child: content,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
          child: Text(
            title,
            style: TextStyle(
              color: _isHovered ? Colors.white : const Color(0xFF667EEA),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  Widget _socialIcon(IconData icon, String url, BuildContext context) {
    return MouseRegion(
      onEnter: (_) => _updateHoverState(true),
      onExit: (_) => _updateHoverState(false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: Matrix4.identity()..scale(_isHovered ? 1.2 : 1.0),
        child: IconButton(
          icon: Icon(icon, color: _isHovered ? Colors.white : const Color(0xFF667EEA)),
          onPressed: () {
            // Placeholder for URL launch
            // Use url_launcher package to open the URL: launch(url);
          },
          iconSize: 24,
        ),
      ),
    );
  }

  // Static variable to track hover state
  static bool _isHovered = false;

  void _updateHoverState(bool isHovered) {
    _isHovered = isHovered;
  }

  Widget _buildPrivacyContent() {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Last updated: December 2024',
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF666666),
              fontStyle: FontStyle.italic,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            '1. Information We Collect\n'
            'We collect information you provide directly to us, such as:\n'
            '• Account registration information (name, email, phone)\n'
            '• Payment information (processed securely by our payment partners)\n'
            '• Order history and preferences\n'
            '• Location data (when you enable location services)\n\n'
            '2. How We Use Your Information\n'
            'We use your information to:\n'
            '• Process your orders and payments\n'
            '• Provide customer support\n'
            '• Send you service-related communications\n'
            '• Improve our services and user experience\n\n'
            '3. Information Sharing\n'
            'We do not sell, trade, or rent your personal information to third parties. We may share information with:\n'
            '• Cinema partners to fulfill your orders\n'
            '• Payment processors to handle transactions\n'
            '• Service providers who assist in our operations\n\n'
            '4. Data Security\n'
            'We implement appropriate security measures to protect your personal information against unauthorized access, alteration, disclosure, or destruction.\n\n'
            '5. Your Rights\n'
            'You have the right to:\n'
            '• Access and update your personal information\n'
            '• Delete your account and associated data\n'
            '• Opt-out of marketing communications\n'
            '• Request a copy of your data\n\n'
            '6. Contact Us\n'
            'For privacy-related questions, please contact us at: privacy@cinezy.com',
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF333333),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTermsContent() {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Last updated: December 2024',
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF666666),
              fontStyle: FontStyle.italic,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            '1. Acceptance of Terms\n'
            'By downloading, installing, or using the Cinezy mobile application, you agree to be bound by these Terms and Conditions. If you do not agree to these terms, please do not use our service.\n\n'
            '2. Service Description\n'
            'Cinezy provides a mobile platform that allows users to:\n'
            '• Order snacks and beverages for delivery to cinema seats\n'
            '• Pay for cinema parking through the app\n'
            '• Access cinema-related services and information\n\n'
            '3. User Accounts\n'
            'You must create an account to use our services. You are responsible for maintaining the confidentiality of your account credentials and for all activities that occur under your account.\n\n'
            '4. Payment Terms\n'
            'All payments are processed securely through our payment partners. Prices are subject to change without notice. Refunds are available according to our refund policy.\n\n'
            '5. User Conduct\n'
            'Users agree not to:\n'
            '• Use the service for any illegal or unauthorized purpose\n'
            '• Interfere with or disrupt the service\n'
            '• Attempt to gain unauthorized access to our systems\n\n'
            '6. Limitation of Liability\n'
            'Cinezy shall not be liable for any indirect, incidental, special, or consequential damages arising from your use of the service.\n\n'
            '7. Contact Information\n'
            'For questions about these Terms & Conditions, please contact us at: legal@cinezy.com',
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF333333),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}