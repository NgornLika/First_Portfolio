import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio_webapp/controller/header_controller.dart';
import 'package:portfolio_webapp/models/header_item.dart';
import 'package:portfolio_webapp/utils/constants.dart';
import 'package:portfolio_webapp/utils/screen_helper.dart';
import 'package:responsive_framework/responsive_framework.dart' as rf;
import 'package:get/get.dart';

List<HeaderItem> headerItems = [
  HeaderItem(title: "Home", sectionKey: 'home'),
  HeaderItem(title: "My Intro", sectionKey: 'intro'),
  HeaderItem(title: "Education", sectionKey: 'education'),
  HeaderItem(title: "Blogs", sectionKey: 'blogs'),
  HeaderItem(title: "HIRE ME", sectionKey: 'contact', isButton: true),
];

class HeaderLogo extends StatelessWidget {
  const HeaderLogo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {},
        child: RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: "NGL",
                style: GoogleFonts.oswald(
                  color: Colors.white,
                  fontSize: 32.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextSpan(
                text: ".",
                style: GoogleFonts.oswald(
                  color: kTextPnikColor,
                  fontSize: 36.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HeaderRow extends StatelessWidget {
  final Function(String) onNavTap;

  const HeaderRow({Key? key, required this.onNavTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return rf.ResponsiveVisibility(
      visible: false,
      visibleConditions: [rf.Condition.largerThan(name: rf.MOBILE)],
      child: Obx(() => Row(
        children: headerItems.asMap().entries.map((entry) {
          int index = entry.key;
          HeaderItem item = entry.value;
          bool isSelected = headerController.selectedIndex.value == index;

          Widget textWidget = Text(
            item.title,
            style: GoogleFonts.ubuntu(
              color: isSelected ? Colors.black : Colors.black54,
              fontSize: 16.0,
              fontWeight: FontWeight.bold,
              decoration:
              isSelected ? TextDecoration.underline : TextDecoration.none,
              decorationColor: kTextPnikColor,
              decorationThickness: 2,
            ),
          );

          return MouseRegion(
            cursor: SystemMouseCursors.click,
            child: Container(
              margin: const EdgeInsets.only(right: 30.0),
              child: GestureDetector(
                onTap: () {
                  headerController.select(index);
                  if (item.onTap != null) item.onTap!();
                  onNavTap(item.sectionKey ?? '');
                },
                child: item.isButton
                    ? Container(
                  decoration: BoxDecoration(
                    color: kTextPnikColor,
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20.0, vertical: 5.0),
                  child: textWidget,
                )
                    : textWidget,
              ),
            ),
          );
        }).toList(),
      )),
    );
  }
}

class Header extends StatelessWidget {
  final Function(String) onNavTap;

  const Header({Key? key, required this.onNavTap}) : super(key: key);

  Widget buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const HeaderLogo(),
          HeaderRow(onNavTap: onNavTap),
        ],
      ),
    );
  }

  Widget buildMobileHeader(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const HeaderLogo(),
            GestureDetector(
              onTap: () {
                Scaffold.of(context).openEndDrawer();
              },
              child: const Icon(
                Icons.menu,
                color: Colors.white,
                size: 28.0,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ScreenHelper(
      desktop: buildHeader(),
      tablet: buildHeader(),
      mobile: buildMobileHeader(context),
    );
  }
}
