import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../utils/fade_in_scroll.dart';
import '../utils/responsive.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = Responsive.isMobile(context);

    return FadeInOnScroll(
      child: SafeArea(
        child: Container(
          width: double.infinity,
          height: isMobile ? 400 : 600,
          decoration: const BoxDecoration(
            color: Color(0xFFA91414),
          ),
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 16 : 80,
            vertical: isMobile ? 20 : 80,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 800),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        'assets/hero_logo${isMobile ? '_low_res' : ''}.png',
                        height: isMobile ? 120 : 200,
                        width: isMobile ? 120 : 200,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return const SizedBox.shrink();
                        },
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          'Welcome to Cinezy!',
                          style: TextStyle(
                            fontSize: isMobile ? 28 : 48,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            shadows: const [
                              Shadow(
                                color: Colors.black38,
                                offset: Offset(3, 3),
                                blurRadius: 6,
                              ),
                            ],
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Step into the spotlight! Your complete cinema experience in one app - Order snacks, pay for parking, and enjoy the show!',
                    style: TextStyle(
                      fontSize: isMobile ? 14 : 24,
                      color: Colors.white,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 32),
                  OutlinedButton(
                    onPressed: () async {
                      const String appStoreUrl = 'https://your-app-store-link';
                      const String playStoreUrl = 'https://your-play-store-link';
                      final String url = Theme.of(context).platform == TargetPlatform.iOS
                          ? appStoreUrl
                          : playStoreUrl;
                      if (await canLaunchUrl(Uri.parse(url))) {
                        await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
                      }
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Colors.white, width: 2),
                      padding: EdgeInsets.symmetric(
                        horizontal: isMobile ? 20 : 40,
                        vertical: isMobile ? 12 : 20,
                      ),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      backgroundColor: Colors.transparent,
                      splashFactory: InkRipple.splashFactory,
                    ),
                    child: Semantics(
                      label: 'Download the Cinezy app',
                      child: const Text(
                        'DOWNLOAD NOW',
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                  if (!isMobile) ...[
                    const SizedBox(height: 16),
                    GestureDetector(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text('App Preview'),
                            content: const Text('Preview the Cinezy app experience here.'),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text('Close'),
                              ),
                            ],
                          ),
                        );
                      },
                      child: const Text(
                        'Preview the App Experience',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}