import 'package:flutter/material.dart';
import 'package:portfolio_webapp/utils/screen_helper.dart'; // adjust import
import 'package:google_fonts/google_fonts.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:animate_do/animate_do.dart';
import 'package:portfolio_webapp/utils/constants.dart';

class ProfileSection extends StatelessWidget {
  const ProfileSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenHelper(
      mobile: _buildMobile(context),
      tablet: _buildTablet(context),
      desktop: _buildDesktop(context),
    );
  }

  // ---------- Mobile Layout ----------
  Widget _buildMobile(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 20),
          _buildImageSection(context, height: 300),
          _buildTextSection(context, isMobile: true, fontScale: 0.9),
        ],
      ),
    );
  }

  // ---------- Tablet Layout ----------
  Widget _buildTablet(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 3,
            child: _buildTextSection(context, fontScale: 1.1),
          ),
          const SizedBox(width: 20),
          Expanded(
            flex: 2,
            child: _buildImageSection(
              context,
              height: MediaQuery.of(context).size.height * 0.5,
            ),
          ),
        ],
      ),
    );
  }

  // ---------- Desktop Layout ----------
  Widget _buildDesktop(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 40),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 2,
            child: _buildTextSection(context, fontScale: 1.3),
          ),
          const SizedBox(width: 40),
          Expanded(
            flex: 1,
            child: _buildImageSection(
              context,
              height: MediaQuery.of(context).size.height * 0.6,
            ),
          ),
        ],
      ),
    );
  }

  // ---------- Text Section ----------
  Widget _buildTextSection(BuildContext context,
      {bool isMobile = false, double fontScale = 1.0}) {
    return SlideInLeft(
      duration: const Duration(milliseconds: 500),
      child: Column(
        crossAxisAlignment:
        isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Hello!",
            style: GoogleFonts.raleway(
              color: kTextPnikColor,
              fontWeight: FontWeight.w900,
              fontSize: 18.0 * fontScale,
            ),
          ),
          const SizedBox(height: 5),
          AnimatedTextKit(
            repeatForever: true,
            pause: const Duration(seconds: 2),
            animatedTexts: [
              TypewriterAnimatedText(
                "Ngorn LIKA",
                textStyle: GoogleFonts.oswald(
                  color: Colors.white,
                  fontSize: 35.0 * fontScale,
                  fontWeight: FontWeight.w900,
                  height: 1.3,
                ),
                speed: const Duration(milliseconds: 200),
              ),
            ],
          ),
          const SizedBox(height: 10.0),
          Text(
            "Full-stack developer",
            style: GoogleFonts.ubuntu(
              color: kCaptionColor,
              fontSize: 18.0 * fontScale,
            ),
          ),
          const SizedBox(height: 10.0),
          Text(
            "I'm a passionate and curious developer who loves turning ideas into real, "
                "functional applications. I enjoy working on both the frontend and backend—"
                "building clean, responsive user interfaces with tools like React.js and Flutter.",
            textAlign: isMobile ? TextAlign.center : TextAlign.start,
            style: GoogleFonts.ubuntu(
              color: kCaptionColor,
              fontSize: 14.0 * fontScale,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Need a full custom website?",
                style: GoogleFonts.ubuntu(
                  color: kCaptionColor,
                  fontSize: 15.0 * fontScale,
                ),
              ),
              GestureDetector(
                onTap: () {},
                child: MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: Text(
                    " Got a project? Let's talk.",
                    style: GoogleFonts.ubuntu(
                      color: Colors.black45,
                      fontSize: 15.0 * fontScale,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20.0),
          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: Container(
              decoration: BoxDecoration(
                color: kTextPnikColor,
                borderRadius: BorderRadius.circular(8.0),
              ),
              height: 40.0,
              padding: const EdgeInsets.symmetric(horizontal: 28.0),
              child: TextButton(
                onPressed: () {},
                child: Text(
                  "GET STARTED",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 13.0 * fontScale,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------- Image Section ----------
  Widget _buildImageSection(BuildContext context, {required double height}) {
    return SlideInRight(
      duration: const Duration(milliseconds: 500),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: Image.asset(
            "assets/profile.png",
            fit: BoxFit.cover,
            height: height,
          ),
        ),
      ),
    );
  }
}