import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio_webapp/models/education.dart';
import 'package:portfolio_webapp/utils/constants.dart';
import 'package:portfolio_webapp/utils/screen_helper.dart';

final List<Education> educationList = [
  Education(
    description:
    "Currently pursuing a Bachelor's degree in Computer Science, focusing on databases, programming, and data analysis. Actively building skills in SQL, C#, Flutter, and data visualization.",
    linkName: "https://www.rupp.edu.kh",
    period: "2023 - Present",
  ),
  Education(
    description:
    "Completed high school with a strong foundation in mathematics and computer basics, which built my interest in technology and data science.",
    linkName: "https://moeys.gov.kh",
    period: "2020 - 2023",
  ),
];

class EducationSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: ScreenHelper(
        desktop: _buildUi(kDesktopMaxWidth),
        tablet: _buildUi(kTabletMaxWidth),
        mobile: _buildUi(getMobileMaxWidth(context)),
      ),
    );
  }

  Widget _buildUi(double width) {
    return Container(
      alignment: Alignment.center,
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            "EDUCATION",
            style: GoogleFonts.oswald(
              color: kTextPnikColor,
              fontWeight: FontWeight.w900,
              fontSize: 30.0,
              height: 1.3,
            ),
          ),
          SizedBox(height: 5.0),
          Wrap(
            children: [
              Container(
                constraints: BoxConstraints(maxWidth: 400.0),
                child: Text(
                  "I'm constantly learning to improve my skills. ",
                  style: TextStyle(
                    color: kCaptionColor,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 40.0),
          LayoutBuilder(
            builder: (context, constraints) {
              return Wrap(
                spacing: 20.0,
                runSpacing: 20.0,
                children: educationList.map((education) {
                  return Container(
                    width: constraints.maxWidth / 2.0 - 20.0,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          education.period,
                          style: GoogleFonts.oswald(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 20.0,
                          ),
                        ),
                        SizedBox(height: 5.0),
                        Text(
                          education.description,
                          maxLines: 4,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: kCaptionColor,
                            height: 1.5,
                          ),
                        ),
                        SizedBox(height: 20.0),
                        MouseRegion(
                          cursor: SystemMouseCursors.click,
                          child: GestureDetector(
                            onTap: () {},
                            child: Text(
                              education.linkName,
                              style: TextStyle(color: Colors.blueAccent),
                            ),
                          ),
                        ),
                        SizedBox(height: 40.0),
                      ],
                    ),
                  );
                }).toList(),
              );
            },
          )
        ],
      ),
    );
  }

}
