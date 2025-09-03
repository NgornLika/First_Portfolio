import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio_webapp/models/design_process.dart';
import 'package:portfolio_webapp/utils/constants.dart';
import 'package:portfolio_webapp/utils/screen_helper.dart';

final List<DesignProcess> designProcesses = [
  DesignProcess(
    title: "DESIGN",
    imagePath: "assets/ux.png",
    subtitle: "Crafting intuitive and engaging user experiences",
  ),
  DesignProcess(
    title: "DEVELOP",
    imagePath: "assets/developer.png",
    subtitle: "Turning ideas into functional and scalable applications",
  ),
  DesignProcess(
    title: "C#",
    imagePath: "assets/c-sharp.png",
    subtitle: "Building robust desktop and enterprise applications",
  ),
  DesignProcess(
    title: "Java",
    imagePath: "assets/java.png",
    subtitle: "Creating cross-platform solutions with object-oriented power",
  ),
];
class CvSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      child: ScreenHelper(
        desktop: _buildUi(context, kDesktopMaxWidth),
        tablet: _buildUi(context, kTabletMaxWidth),
        mobile: _buildUi(context, getMobileMaxWidth(context)),
      ),
    );
  }

  Widget _buildUi(BuildContext context, double width) {
    return Container(
      width: width,
      alignment: Alignment.center,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(40,0,40,40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "BETTER DESIGN,\nBETTER EXPERIENCES",
                  style: GoogleFonts.oswald(
                    color: Colors.white70,
                    fontWeight: FontWeight.w900,
                    height: 1.8,
                    fontSize: 22.0,
                  ),
                ),
                GestureDetector(
                  onTap: () {},
                  child: MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: Text(
                      "DOWNLOAD CV",
                      style: GoogleFonts.oswald(
                        color: kTextPnikColor,
                        fontWeight: FontWeight.w900,
                        fontSize: 18.0,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 30.0),
            LayoutBuilder(
              builder: (_context, constraints) {
                return Wrap(
                  spacing: 20.0,
                  runSpacing: 20.0,
                  children: designProcesses.map((process) {
                    return Container(
                      width: 280,
                      height: 160,
                      padding: EdgeInsets.all(20.0),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(16.0),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            children: [
                              Image.asset(
                                process.imagePath,
                                width: 40.0,
                              ),
                              SizedBox(width: 20.0),
                              Text(
                                process.title,
                                style: GoogleFonts.oswald(
                                  fontSize: 20.0,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 15.0),
                          Text(
                            process.subtitle,
                            style: TextStyle(
                              fontSize: 14.0,
                              height: 1.5,
                              color: Colors.grey[800],
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
