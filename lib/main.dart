import 'package:flutter/material.dart';
import 'package:universal_platform/universal_platform.dart';
import 'sections/hero_section.dart';
import 'sections/offerings_section.dart';
import 'sections/why_choose_section.dart';
import 'sections/about_section.dart';
import 'sections/contact_section.dart';
import 'sections/footer_section.dart';
import 'sections/download_section.dart';
import 'sections/privacy_page.dart';
import 'sections/terms_page.dart';

void main() {
  runApp(const CinezyApp());
}

class CinezyApp extends StatelessWidget {
  const CinezyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cinezy',
      theme: ThemeData(
        primaryColor: const Color(0xFFFF6B6B),
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'NotoSans',
      ),
      // Add ScrollBehavior for smooth scrolling on web
      scrollBehavior: const MaterialScrollBehavior().copyWith(
        scrollbars: UniversalPlatform.isWeb,
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => HomeScreen(),
        '/privacy': (context) => const PrivacyPage(),
        '/terms': (context) => const TermsPage(),
      },
    );
  }
}

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  // Global keys for scrolling to sections
  final GlobalKey heroKey = GlobalKey();
  final GlobalKey aboutKey = GlobalKey();
  final GlobalKey offeringsKey = GlobalKey();
  final GlobalKey whyChooseKey = GlobalKey();
  final GlobalKey contactKey = GlobalKey();
  final GlobalKey downloadKey = GlobalKey();
  final GlobalKey footerKey = GlobalKey();

  void _scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Check if screen is mobile-sized
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/logo.png',
              height: 60,
              width: 60,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return const SizedBox.shrink();
              },
            ),
            const SizedBox(width: 10),
            const Text(
              '🎬 Cinezy',
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF111827),
        // Show actions on desktop, drawer on mobile
        actions: isMobile
            ? null
            : [
                TextButton(
                  onPressed: () => _scrollToSection(heroKey),
                  child: const Text('Home', style: TextStyle(color: Colors.white)),
                ),
                TextButton(
                  onPressed: () => _scrollToSection(aboutKey),
                  child: const Text('About', style: TextStyle(color: Colors.white)),
                ),
                TextButton(
                  onPressed: () => _scrollToSection(offeringsKey),
                  child: const Text('Services', style: TextStyle(color: Colors.white)),
                ),
                TextButton(
                  onPressed: () => _scrollToSection(contactKey),
                  child: const Text('Contact', style: TextStyle(color: Colors.white)),
                ),
                TextButton(
                  onPressed: () => _scrollToSection(downloadKey),
                  child: const Text('Download', style: TextStyle(color: Colors.white)),
                ),
                TextButton(
                  onPressed: () => Navigator.pushNamed(context, '/terms'),
                  child: const Text('Terms', style: TextStyle(color: Colors.white)),
                ),
              ],
      ),
      drawer: isMobile
          ? Drawer(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  DrawerHeader(
                    decoration: BoxDecoration(
                      color: const Color(0xFF111827),
                    ),
                    child: Row(
                      children: [
                        Image.asset(
                          'assets/logo.png',
                          height: 50,
                          width: 50,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) {
                            return const SizedBox.shrink();
                          },
                        ),
                        const SizedBox(width: 10),
                        const Text(
                          '🎬 Cinezy',
                          style: TextStyle(color: Colors.white, fontSize: 20),
                        ),
                      ],
                    ),
                  ),
                  ListTile(
                    title: const Text('Home'),
                    onTap: () {
                      Navigator.pop(context);
                      _scrollToSection(heroKey);
                    },
                  ),
                  ListTile(
                    title: const Text('About'),
                    onTap: () {
                      Navigator.pop(context);
                      _scrollToSection(aboutKey);
                    },
                  ),
                  ListTile(
                    title: const Text('Services'),
                    onTap: () {
                      Navigator.pop(context);
                      _scrollToSection(offeringsKey);
                    },
                  ),
                  ListTile(
                    title: const Text('Contact'),
                    onTap: () {
                      Navigator.pop(context);
                      _scrollToSection(contactKey);
                    },
                  ),
                  ListTile(
                    title: const Text('Download'),
                    onTap: () {
                      Navigator.pop(context);
                      _scrollToSection(downloadKey);
                    },
                  ),
                  ListTile(
                    title: const Text('Terms'),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pushNamed(context, '/terms');
                    },
                  ),
                  ListTile(
                    title: const Text('Privacy'),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pushNamed(context, '/privacy');
                    },
                  ),
                ],
              ),
            )
          : null,
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              key: heroKey,
              child: const HeroSection(),
            ),
            SizedBox(
              key: aboutKey,
              child: const AboutSection(),
            ),
            SizedBox(
              key: offeringsKey,
              child: const OfferingsSection(),
            ),
            SizedBox(
              key: whyChooseKey,
              child: const WhyChooseSection(),
            ),
            SizedBox(
              key: contactKey,
              child: const ContactSection(),
            ),
            SizedBox(
              key: downloadKey,
              child: const DownloadSection(),
            ),
            SizedBox(
              key: footerKey,
              child: const FooterSection(),
            ),
          ],
        ),
      ),
    );
  }
}