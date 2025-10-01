import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class Pdf4Screen extends StatelessWidget {
  Pdf4Screen({super.key});

  Future<Uint8List> _generatePdf() async {
    final pdf = pw.Document();

    // Profile Image
    final profileImage = pw.MemoryImage(
      (await rootBundle.load('images/1.jpg')).buffer.asUint8List(),
    );

    // 👉 simplified: no await, just text icons
    pw.Widget leftItemWithIcon(String iconText, String text) {
      return pw.Padding(
        padding: const pw.EdgeInsets.symmetric(vertical: 2),
        child: pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.center,
          children: [
            pw.Text(
              iconText,
              style: const pw.TextStyle(color: PdfColors.white, fontSize: 12),
            ),
            pw.SizedBox(width: 6),
            pw.Expanded(
              child: pw.Text(
                text,
                style: const pw.TextStyle(color: PdfColors.white, fontSize: 9),
              ),
            ),
          ],
        ),
      );
    }

    // Page Layout
    pdf.addPage(
      pw.MultiPage(
        margin: const pw.EdgeInsets.all(0),
        build: (context) => [
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // Left Panel
              pw.Container(
                width: 250,
                height: PdfPageFormat.a4.availableHeight,
                color: PdfColor.fromHex("#0A91C3"),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    // Profile Image
                    pw.Container(
                      width: 250,
                      height: 170,
                      child: pw.Image(profileImage, fit: pw.BoxFit.cover),
                    ),
                    pw.SizedBox(height: 10),

                    pw.Padding(
                      padding: pw.EdgeInsets.all(10),
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text(
                            "STEPHEN COLBERT",
                            style: pw.TextStyle(
                              fontSize: 20,
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColors.white,
                            ),
                          ),
                          pw.Text(
                            "Front-end Developer",
                            style: const pw.TextStyle(
                              fontSize: 9,
                              color: PdfColors.white,
                            ),
                          ),
                          pw.SizedBox(height: 20),

                          // CONTACT
                          pw.Text(
                            "CONTACT",
                            style: pw.TextStyle(
                              color: PdfColors.white,
                              fontWeight: pw.FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          pw.SizedBox(height: 6),

                          leftItemWithIcon(".", "21 Street, Texas USA"),
                          leftItemWithIcon(".", "+324 4445678"),
                          leftItemWithIcon(".", "info@yourdomain.com"),
                          leftItemWithIcon(".", "www.yourdomain.com"),

                          pw.SizedBox(height: 20),
                          pw.Container(height: 2, color: PdfColors.white),
                          pw.SizedBox(height: 20),

                          // SKILLS
                          pw.Text(
                            "SKILLS",
                            style: pw.TextStyle(
                              color: PdfColors.white,
                              fontWeight: pw.FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          pw.SizedBox(height: 6),
                          skillBar("HTML", 0.8),
                          skillBar("CSS", 0.7),
                          skillBar("SASS", 0.9),
                          skillBar("JS", 0.6),
                          skillBar("JQUERY", 0.88),

                          pw.SizedBox(height: 20),
                          pw.Container(height: 2, color: PdfColors.white),
                          pw.SizedBox(height: 20),

                          // SOCIAL
                          pw.Text(
                            "SOCIAL",
                            style: pw.TextStyle(
                              color: PdfColors.white,
                              fontWeight: pw.FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          pw.SizedBox(height: 6),

                          leftItemWithIcon("f", "Yourname@facebook"),
                          leftItemWithIcon("b", "Yourname@twitter"),
                          leftItemWithIcon("y", "Yourname@youtube"),
                          leftItemWithIcon("in", "Yourname@linkedin"),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              pw.SizedBox(width: 15),

              // // Right Panel
              // pw.Expanded(
              //   child: pw.Padding(
              //     padding: pw.EdgeInsets.symmetric(
              //       vertical: 40,
              //       horizontal: 20,
              //     ),
              //     child: pw.Column(
              //       crossAxisAlignment: pw.CrossAxisAlignment.start,
              //       children: [
              //         sectionTitle("ABOUT US"),
              //         pw.SizedBox(height: 10),
              //         pw.Text(
              //           "Lorem ipsum dolor sit amet consectetur adipisicing elit. "
              //           "Perspiciatis illo fugit officiis distinctio culpa officia "
              //           "totam atque exercitationem inventore repudiandae?",
              //           style: const pw.TextStyle(fontSize: 12),
              //         ),
              //         pw.SizedBox(height: 20),
              //         pw.Container(
              //           height: 2,
              //           color: PdfColor.fromHex("#AAE0F5"),
              //         ),
              //         pw.SizedBox(height: 20),

              //         sectionTitle("WORK EXPERIENCE"),
              //         timelineItem(
              //           "2019 - 2020",
              //           "Lorem ipsum dolor sit amet.",
              //         ),
              //         timelineItem(
              //           "2020 - 2021",
              //           "Lorem ipsum dolor sit amet.",
              //         ),
              //         timelineItem(
              //           "2021 - Present",
              //           "Lorem ipsum dolor sit amet.",
              //         ),

              //         pw.Container(
              //           height: 2,
              //           color: PdfColor.fromHex("#AAE0F5"),
              //         ),
              //         pw.SizedBox(height: 20),

              //         sectionTitle("EDUCATION"),
              //         timelineItem(
              //           "2010 - 2021",
              //           "Web Designing (Texas University)",
              //         ),
              //         timelineItem("2000 - 2010", "Texas International School"),

              //         pw.Container(
              //           height: 2,
              //           color: PdfColor.fromHex("#AAE0F5"),
              //         ),
              //         pw.SizedBox(height: 20),

              //         sectionTitle("HOBBY"),
              //         pw.SizedBox(height: 10),

              //         pw.Row(
              //           // mainAxisAlignment: pw.MainAxisAlignment.,
              //           children: [
              //             hobbyCircle("Reading"),
              //             pw.Container(
              //               height: 2,
              //               width: 20,
              //               color: PdfColors.cyan900,
              //             ),
              //             hobbyCircle("Game"),
              //             pw.Container(
              //               height: 2,
              //               width: 20,
              //               color: PdfColors.cyan900,
              //             ),
              //             hobbyCircle("Music"),
              //             pw.Container(
              //               height: 2,
              //               width: 20,
              //               color: PdfColors.cyan900,
              //             ),
              //             hobbyCircle("Leaves"),
              //           ],
              //         ),
              //            ],
              //     ),
              //   ),
              // ),
              pw.Expanded(
                child: pw.Padding(
                  padding: pw.EdgeInsets.symmetric(
                    vertical: 40,
                    horizontal: 20,
                  ),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      sectionTitle("ABOUT US"),
                      pw.SizedBox(height: 10),

                      pw.Text(
                        "Lorem ipsum dolor sit amet consectetur adipisicing elit. "
                        "Perspiciatis illo fugit officiis distinctio culpa officia "
                        "totam atque exercitationem inventore repudiandae?",
                        style: const pw.TextStyle(
                          fontSize: 12,
                          lineSpacing: 1.2,
                        ),
                      ),
                      pw.SizedBox(height: 20),
                      pw.Container(
                        height: 2,
                        width: double.infinity,
                        // color: PdfColors.white,
                        color: PdfColor.fromHex("#AAE0F5"),
                      ),
                      pw.SizedBox(height: 20),
                      sectionTitle("WORK EXPERIENCE"),

                      pw.Row(
                        children: [
                          pw.Column(
                            mainAxisAlignment: pw.MainAxisAlignment.center,
                            crossAxisAlignment: pw.CrossAxisAlignment.center,
                            children: [
                              pw.Container(
                                width: 5,
                                height: 5,
                                margin: const pw.EdgeInsets.only(top: 3),
                                decoration: pw.BoxDecoration(
                                  // color: PdfColors.cyan900,
                                  color: PdfColor.fromHex("#AAE0F5"),
                                  shape: pw.BoxShape.circle,
                                ),
                              ),
                              pw.Container(
                                width: 2,
                                height: 70,
                                margin: const pw.EdgeInsets.only(top: 3),
                                decoration: pw.BoxDecoration(
                                  color: PdfColor.fromHex("#AAE0F5"),
                                  // shape: pw.BoxShape.circle,
                                ),
                              ),
                              pw.Container(
                                width: 5,
                                height: 5,
                                margin: const pw.EdgeInsets.only(top: 3),
                                decoration: pw.BoxDecoration(
                                  // color: PdfColors.cyan900,
                                  shape: pw.BoxShape.circle,
                                  color: PdfColor.fromHex("#AAE0F5"),
                                ),
                              ),
                              pw.Container(
                                width: 2,
                                height: 60,
                                margin: const pw.EdgeInsets.only(top: 3),
                                decoration: pw.BoxDecoration(
                                  color: PdfColor.fromHex("#AAE0F5"),
                                  // shape: pw.BoxShape.circle,
                                ),
                              ),
                              pw.Container(
                                width: 5,
                                height: 5,
                                margin: const pw.EdgeInsets.only(top: 3),
                                decoration: pw.BoxDecoration(
                                  // color: PdfColors.cyan900,
                                  shape: pw.BoxShape.circle,
                                  color: PdfColor.fromHex("#AAE0F5"),
                                ),
                              ),
                              pw.Container(
                                width: 2,
                                height: 50,
                                margin: const pw.EdgeInsets.only(top: 3),
                                decoration: pw.BoxDecoration(
                                  color: PdfColor.fromHex("#AAE0F5"),
                                  // shape: pw.BoxShape.circle,
                                ),
                              ),
                            ],
                          ),
                          pw.Column(
                            mainAxisAlignment: pw.MainAxisAlignment.start,
                            children: [
                              pw.SizedBox(height: 10),

                              timelineItem(
                                "2019 - 2020",
                                "Lorem ipsum dolor sit amet.",
                              ),
                              pw.SizedBox(height: 10),
                              timelineItem(
                                "2020 - 2021",
                                "Lorem ipsum dolor sit amet.",
                              ),
                              pw.SizedBox(height: 10),

                              timelineItem(
                                "2021 - Present",
                                "Lorem ipsum dolor sit amet.",
                              ),
                              pw.SizedBox(height: 15),
                            ],
                          ),
                        ],
                      ),
                      pw.Container(
                        height: 2,
                        width: double.infinity,
                        // color: PdfColors.white,
                        color: PdfColor.fromHex("#AAE0F5"),
                      ),
                      pw.SizedBox(height: 10),

                      sectionTitle("EDUCATION"),
                      pw.SizedBox(height: 10),

                      pw.Row(
                        children: [
                          pw.Column(
                            mainAxisAlignment: pw.MainAxisAlignment.start,
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Container(
                                width: 5,
                                height: 5,
                                margin: const pw.EdgeInsets.only(top: 3),
                                decoration: pw.BoxDecoration(
                                  // color: PdfColors.cyan900,
                                  color: PdfColor.fromHex("#AAE0F5"),
                                  shape: pw.BoxShape.circle,
                                ),
                              ),
                              pw.Container(
                                width: 2,
                                height: 55,
                                margin: const pw.EdgeInsets.only(top: 3),
                                decoration: pw.BoxDecoration(
                                  color: PdfColor.fromHex("#AAE0F5"),
                                  // shape: pw.BoxShape.circle,
                                ),
                              ),
                              pw.Container(
                                width: 5,
                                height: 5,
                                margin: const pw.EdgeInsets.only(top: 3),
                                decoration: pw.BoxDecoration(
                                  // color: PdfColors.cyan900,
                                  shape: pw.BoxShape.circle,
                                  color: PdfColor.fromHex("#AAE0F5"),
                                ),
                              ),
                              pw.Container(
                                width: 2,
                                height: 50,
                                margin: const pw.EdgeInsets.only(top: 3),
                                decoration: pw.BoxDecoration(
                                  color: PdfColor.fromHex("#AAE0F5"),
                                  // shape: pw.BoxShape.circle,
                                ),
                              ),
                            ],
                          ),
                          pw.Column(
                            mainAxisAlignment: pw.MainAxisAlignment.start,
                            children: [
                              // pw.SizedBox(height: 10),
                              timelineItem(
                                "2010 - 2021",
                                "Web Designing (Texas University)",
                              ),
                              timelineItem(
                                "2000 - 2010",
                                "Texas International School",
                              ),

                              // pw.SizedBox(height: 15),
                            ],
                          ),
                        ],
                      ),
                      pw.SizedBox(height: 10),
                      pw.Container(
                        height: 2,
                        width: double.infinity,
                        // color: PdfColors.white,
                        color: PdfColor.fromHex("#AAE0F5"),
                      ),
                      pw.SizedBox(height: 10),
                      sectionTitle("HOBBY"),
                      pw.SizedBox(height: 10),

                      pw.Row(
                        // mainAxisAlignment: pw.MainAxisAlignment.,
                        children: [
                          hobbyCircle("Reading"),
                          pw.Container(
                            height: 2,
                            width: 20,
                            color: PdfColors.cyan900,
                          ),
                          hobbyCircle("Game"),
                          pw.Container(
                            height: 2,
                            width: 20,
                            color: PdfColors.cyan900,
                          ),
                          hobbyCircle("Music"),
                          pw.Container(
                            height: 2,
                            width: 20,
                            color: PdfColors.cyan900,
                          ),
                          hobbyCircle("Leaves"),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );

    return pdf.save();
  }

  // Helpers
  static pw.Widget sectionTitle(String text) => pw.Padding(
    padding: const pw.EdgeInsets.only(bottom: 4),
    child: pw.Text(
      text,
      style: pw.TextStyle(
        color: PdfColor.fromHex("#AAE0F5"),
        fontWeight: pw.FontWeight.bold,
        fontSize: 16,
      ),
    ),
  );

  static pw.Widget timelineItem(String year, String title) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 4),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          // pw.Container(
          //   width: 5,
          //   height: 5,
          //   margin: const pw.EdgeInsets.only(top: 3),
          //   decoration: const pw.BoxDecoration(
          //     color: PdfColors.cyan900,
          //     shape: pw.BoxShape.circle,
          //   ),
          // ),
          pw.SizedBox(width: 6),
          pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                year,
                style: pw.TextStyle(fontSize: 12, color: PdfColors.grey700),
              ),
              pw.SizedBox(height: 6),

              pw.Text(
                title,
                style: pw.TextStyle(
                  fontSize: 12,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.grey700,
                ),
              ),
              pw.SizedBox(height: 2),
              pw.Text(
                "Lorem ipsum dolor sit amet consectetur adipisicing\n elit. Nostrum, voluptatibus!",
                style: const pw.TextStyle(fontSize: 9),
              ),
            ],
          ),
        ],
      ),
    );
  }

  static pw.Widget skillBar(String skill, double value) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 2),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            skill,
            style: const pw.TextStyle(color: PdfColors.white, fontSize: 10),
          ),
          pw.SizedBox(height: 6),

          pw.LinearProgressIndicator(
            value: value,
            backgroundColor: PdfColor.fromInt(0xff05ADE7),
            valueColor: PdfColors.white,
            minHeight: 4,
          ),
        ],
      ),
    );
  }

  static pw.Widget hobbyCircle(String text) {
    return pw.Container(
      width: 50,
      height: 50,
      alignment: pw.Alignment.center,
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.cyan900, width: 1),
        shape: pw.BoxShape.circle,
      ),
      child: pw.Text(
        text,
        style: const pw.TextStyle(fontSize: 11, color: PdfColors.cyan900),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Resume PDF Generator"),
        actions: [
          IconButton(
            icon: const Icon(Icons.print),
            onPressed: () async {
              final pdfBytes = await _generatePdf();
              await Printing.layoutPdf(onLayout: (format) async => pdfBytes);
            },
          ),
        ],
      ),
      body: const Center(
        child: Text(
          "Preview of Resume\nPress Print Icon to generate PDF",
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
