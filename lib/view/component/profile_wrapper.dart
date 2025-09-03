import 'package:flutter/material.dart';
import 'package:portfolio_webapp/utils/constants.dart';
import 'package:portfolio_webapp/utils/screen_helper.dart';
import 'package:portfolio_webapp/view/component/profile_section.dart'; // <-- use the widget we built earlier

class ProfileWrapper extends StatelessWidget {
  const ProfileWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;

    return Container(
      width: double.infinity,
      height: screenHeight,
      child: ScreenHelper(
        desktop: _buildDesktop(context),
        tablet: _buildTablet(context),
        mobile: _buildMobile(context),
      ),
    );
  }
}

// Desktop layout - FULL WIDTH
Widget _buildDesktop(BuildContext context) {
  return Container(
    width: double.infinity,
    child: const ProfileSection(), // No constraints - full width
  );
}

// Tablet layout - FULL WIDTH
Widget _buildTablet(BuildContext context) {
  return Container(
    width: double.infinity,
    child: SingleChildScrollView(
      child: const ProfileSection(), // No constraints - full width
    ),
  );
}

// Mobile layout - FULL WIDTH
Widget _buildMobile(BuildContext context) {
  return Container(
    width: double.infinity,
    constraints: BoxConstraints(
      minHeight: MediaQuery.of(context).size.height, // Fill screen height
    ),
    child: const ProfileSection(), // No constraints - full width
  );
}