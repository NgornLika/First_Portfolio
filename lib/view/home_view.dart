import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio_webapp/utils/constants.dart';
import 'package:portfolio_webapp/view/component/profile_wrapper.dart';
import 'package:portfolio_webapp/view/component/cv_section.dart';
import 'package:portfolio_webapp/view/component/education_section.dart';
import 'package:portfolio_webapp/view/component/header.dart';
import 'package:portfolio_webapp/view/component/footer.dart';

class Globals {
  static final scaffoldKey = GlobalKey<ScaffoldState>();
}

class HomeView extends StatelessWidget {
  HomeView({super.key});

  final ScrollController _scrollController = ScrollController();
  final Map<String, GlobalKey> sectionKeys = {
    'home': GlobalKey(),
    'intro': GlobalKey(),
    'education': GlobalKey(),
    'portfolio': GlobalKey(),
    'blogs': GlobalKey(),
    'contact': GlobalKey(),
  };
  final scrollController = ScrollController();

  void scrollToSection(String key) {
    final context = sectionKeys[key]?.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: Globals.scaffoldKey,
      endDrawer: Drawer(
        backgroundColor: kBackgroundColor,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
            child: ListView.separated(
              itemCount: headerItems.length,
              itemBuilder: (BuildContext context, int index) {
                final item = headerItems[index];

                return MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: item.isButton
                      ? Container(
                    decoration: BoxDecoration(
                      color: kTextPnikColor,
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 28.0),
                    child: TextButton(
                      onPressed: () {
                        Navigator.of(context).maybePop();
                        scrollToSection(item.sectionKey ?? '');
                      },
                      child: Text(
                        item.title,
                        style: GoogleFonts.ubuntu(
                          color: Colors.black,
                          fontSize: 13.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  )
                      : ListTile(
                    title: Text(
                      item.title,
                      style: GoogleFonts.ubuntu(
                        color: Colors.black,
                      ),
                    ),
                    onTap: () {
                      Navigator.of(context).maybePop(); // Close drawer
                      scrollToSection(item.sectionKey ?? '');
                    },
                  ),
                );
              },
              separatorBuilder: (BuildContext context, int index) {
                return const SizedBox(height: 20.0);
              },
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: scrollController,
            child: Column(
              children: [
                SizedBox(height:16),
                Container(key: sectionKeys['home'], child: ProfileWrapper()),
                SizedBox(height: 20.0),
                Container(key: sectionKeys['intro'], child: CvSection()),
                SizedBox(height: 30.0),
                Container(key: sectionKeys['education'], child: EducationSection()),
                Footer(),
              ],
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              color: kBackgroundheaderColor,
              child: Header(
                  onNavTap: scrollToSection
              ),
            ),
          ),
        ],
      ),
    );
  }
}
