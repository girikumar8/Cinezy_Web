import 'package:flutter/material.dart';
import '../utils/fade_in_scroll.dart';
import '../utils/responsive.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    bool isMobile = Responsive.isMobile(context);

    return FadeInOnScroll(
      child: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          color: Colors.white,
        ),
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 20 : 80,
          vertical: 80,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              'About Cinezy',
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Color(0xFF333333),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              height: 4,
              width: 60,
              color: const Color(0xFFFF6B6B),
            ),
            const SizedBox(height: 20),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 800),
              child: const Text(
                'Cinezy is a revolutionary mobile application designed to enhance your cinema experience by eliminating queues and providing seamless digital services.\n\n'
                'Our mission is to transform the traditional cinema experience by providing convenient, contactless services that let you focus on enjoying your movie without the hassle of long queues and waiting times.\n\n'
                'All payments are processed securely through Razorpay, India’s leading payment gateway. We ensure your financial information is protected with bank-level security and encryption.',
                style: TextStyle(
                  fontSize: 18,
                  height: 1.6,
                  color: Color(0xFF333333),
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 20,
              runSpacing: 20,
              alignment: WrapAlignment.center,
              children: [
                _infoCard(
                  '🎬 Our Mission',
                  'To transform the traditional cinema experience with convenient, contactless services.',
                  const Color(0xFF667EEA),
                ),
                _infoCard(
                  '💳 Payment Processing',
                  'Secure payments via Razorpay, complying with all Indian payment regulations.',
                  const Color(0xFF667EEA),
                ),
                _infoCard(
                  '📱 How It Works',
                  'Download our app, create an account, and start ordering with QR code verification.',
                  const Color(0xFF667EEA),
                ),
                _infoCard(
                  '🏢 Business Information',
                  'Cinezy Technologies Pvt. Ltd., registered in India, specializing in cinema tech solutions.',
                  const Color(0xFF667EEA),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoCard(String title, String desc, Color accentColor) {
    return Container(
      width: 350,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 5),
          ),
        ],
      ),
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
            desc,
            style: const TextStyle(
              fontSize: 16,
              color: Color(0xFF333333),
            ),
          ),
        ],
      ),
    );
  }
}