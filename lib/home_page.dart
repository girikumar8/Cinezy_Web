import 'package:flutter/material.dart';
import 'sections/hero_section.dart';
import 'sections/about_section.dart';
import 'sections/offerings_section.dart';
import 'sections/why_choose_section.dart';
import 'sections/contact_section.dart';
import 'sections/footer_section.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: const [
            HeroSection(),
            AboutSection(),
            OfferingsSection(),
            WhyChooseSection(),
            ContactSection(),
            FooterSection(),
          ],
        ),
      ),
    );
  }
}
