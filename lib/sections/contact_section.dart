import 'package:flutter/material.dart';
import '../utils/fade_in_scroll.dart';
import '../utils/responsive.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    bool isMobile = Responsive.isMobile(context);

    return FadeInOnScroll(
      child: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF8F9FA), Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 20 : 80,
          vertical: 80,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              'Get In Touch',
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
            const SizedBox(height: 40),
            Wrap(
              spacing: 20,
              runSpacing: 20,
              alignment: WrapAlignment.center,
              children: [
                _contactCard(
                  '📧 Email Support',
                  [
                    'General Inquiries: info@thecinezy.com',
                    'Technical Support: support@thecinezy.com',
                    'Business Partnerships: business@thecinezy.com',
                    'Legal Matters: legal@thecinezy.com',
                  ],
                  const Color(0xFF667EEA),
                ),
                _contactCard(
                  '📞 Phone Support',
                  [
                    'Customer Care: +91-8142558765',
                    'Business Hours: 9:00 AM - 6:00 PM IST',
                    'Emergency Support: Available 24/7 via email',
                    'Response Time: Within 24 hours',
                  ],
                  const Color(0xFF667EEA),
                ),
                _contactCard(
                  '🏢 Office Address',
                  [
                    'Cinezy Technologies Pvt. Ltd.',
                    'gachiboali, Hyderabad, Telangana',
                    '500032',                    
                    'India',
                  ],
                  const Color(0xFF667EEA),
                ),
              ],
            ),
            const SizedBox(height: 40),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFF6B6B), Color(0xFFEE5A24)],
                ),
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
                  const Text(
                    '💳 Payment Information',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Cinezy uses Razorpay as our secure payment processor for all transactions. Razorpay is RBI approved and complies with all Indian payment regulations. We accept:',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        '• All major credit and debit cards (Visa, Mastercard, RuPay)',
                        style: TextStyle(fontSize: 16, color: Colors.white70),
                      ),
                      Text(
                        '• UPI payments (Google Pay, PhonePe, Paytm, etc.)',
                        style: TextStyle(fontSize: 16, color: Colors.white70),
                      ),
                      Text(
                        '• Net Banking from 50+ banks',
                        style: TextStyle(fontSize: 16, color: Colors.white70),
                      ),
                      Text(
                        '• Digital wallets and EMI options',
                        style: TextStyle(fontSize: 16, color: Colors.white70),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'All payment data is encrypted and never stored on our servers.',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _contactCard(String title, List<String> details, Color accentColor) {
    return Container(
      width: 300,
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
          ...details.map(
            (detail) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                detail,
                style: const TextStyle(
                  fontSize: 16,
                  color: Color(0xFF333333),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}