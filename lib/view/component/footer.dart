import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio_webapp/models/footer_item.dart';
import 'package:portfolio_webapp/utils/constants.dart';
import 'package:portfolio_webapp/utils/screen_helper.dart';

final List<FooterItem> footerItems = [
  FooterItem(
    iconPath: "assets/location.png",
    title: "ADDRESS",
    text1: "St217, Chamkar dong,",
    text2: "Dorng Kor, Phnom Penh",
  ),
  FooterItem(
    iconPath: "assets/emial.png",
    title: "EMAIL",
    text1: "ngornlika88@gmail.com",
    text2: "info@flutter.com",
  ),
  FooterItem(
    iconPath: "assets/telephone.png",
    title: "PHONE",
    text1: "+855  16559131",
    text2: "+855  --------------",
  ),
  FooterItem(
    iconPath: "assets/social.png",
    title: "Facebook",
    text1: "www.facebook.com",
    text2: "",
  )
];

class Footer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: kBackgroundheaderColor,
      child: ScreenHelper(
        desktop: _buildUi(kDesktopMaxWidth, context),
        tablet: _buildUi(kTabletMaxWidth, context),
        mobile: _buildUi(getMobileMaxWidth(context), context),
      ),
    );
  }
}

Widget _buildUi(double width, BuildContext context) {
  return Center(
    child: ConstrainedBox(
      constraints: BoxConstraints(maxWidth: width),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(vertical: 30.0),
                child: Wrap(
                  spacing: 20.0,
                  runSpacing: 20.0,
                  children: footerItems.map((footerItem) {
                    return Container(
                      width: ScreenHelper.isMobile(context)
                          ? constraints.maxWidth / 2.0 - 20.0
                          : constraints.maxWidth / 4.0 - 40.0,
                      padding: EdgeInsets.all(8.0), // added inner padding
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Image.asset(
                                footerItem.iconPath,
                                width: 25.0,
                              ),
                              SizedBox(width: 12.0),
                              Text(
                                footerItem.title,
                                style: GoogleFonts.oswald(
                                  fontSize: 18.0,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10.0),
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: "${footerItem.text1}\n",
                                  style: TextStyle(color: kCaptionColor, height: 1.6),
                                ),
                                TextSpan(
                                  text: "${footerItem.text2}",
                                  style: TextStyle(color: kCaptionColor),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                )
              ),

              Flex(
                direction: ScreenHelper.isMobile(context)
                    ? Axis.vertical
                    : Axis.horizontal,
                mainAxisAlignment: ScreenHelper.isMobile(context)
                    ? MainAxisAlignment.center
                    : MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: EdgeInsets.only(bottom: 15.0),
                    child: Text(
                      "Copyright (c) 2025 Ngorn Lika. All rights Reserved",
                      style: TextStyle(
                        color: kCaptionColor,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 15.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () {},
                          child: MouseRegion(
                            cursor: SystemMouseCursors.click,
                            child: Text(
                              "Privacy Policy",
                              style: TextStyle(
                                color: kCaptionColor,
                              ),
                            ),
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 8.0),
                          child: Text(
                            "|",
                            style: TextStyle(
                              color: kCaptionColor,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {},
                          child: MouseRegion(
                            cursor: SystemMouseCursors.click,
                            child: Text(
                              "Terms & Conditions",
                              style: TextStyle(
                                color: kCaptionColor,
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  )
                ],
              )
            ],
          );
        },
      ),
    ),
  );
}