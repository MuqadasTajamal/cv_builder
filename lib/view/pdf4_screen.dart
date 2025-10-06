// import 'dart:typed_data';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart' show rootBundle;
// import 'package:pdf/pdf.dart';
// import 'package:pdf/widgets.dart' as pw;
// import 'package:printing/printing.dart';

// class Pdf4Screen extends StatelessWidget {
//   Pdf4Screen({super.key});

//   Future<Uint8List> _generatePdf() async {
//     final pdf = pw.Document();

//     // Profile Image
//     final profileImage = pw.MemoryImage(
//       (await rootBundle.load('images/1.jpg')).buffer.asUint8List(),
//     );

//     // 👉 simplified: no await, just text icons
//     pw.Widget leftItemWithIcon(String iconText, String text) {
//       return pw.Padding(
//         padding: const pw.EdgeInsets.symmetric(vertical: 2),
//         child: pw.Row(
//           crossAxisAlignment: pw.CrossAxisAlignment.center,
//           children: [
//             pw.Text(
//               iconText,
//               style: const pw.TextStyle(color: PdfColors.white, fontSize: 12),
//             ),
//             pw.SizedBox(width: 6),
//             pw.Expanded(
//               child: pw.Text(
//                 text,
//                 style: const pw.TextStyle(color: PdfColors.white, fontSize: 9),
//               ),
//             ),
//           ],
//         ),
//       );
//     }

//     // Page Layout
//     pdf.addPage(
//       pw.MultiPage(
//         margin: const pw.EdgeInsets.all(0),
//         build: (context) => [
//           pw.Row(
//             crossAxisAlignment: pw.CrossAxisAlignment.start,
//             children: [
//               // Left Panel
//               pw.Container(
//                 width: 250,
//                 height: PdfPageFormat.a4.availableHeight,
//                 color: PdfColor.fromHex("#0A91C3"),
//                 child: pw.Column(
//                   crossAxisAlignment: pw.CrossAxisAlignment.start,
//                   children: [
//                     // Profile Image
//                     pw.Container(
//                       width: 250,
//                       height: 170,
//                       child: pw.Image(profileImage, fit: pw.BoxFit.cover),
//                     ),
//                     pw.SizedBox(height: 10),

//                     pw.Padding(
//                       padding: pw.EdgeInsets.all(10),
//                       child: pw.Column(
//                         crossAxisAlignment: pw.CrossAxisAlignment.start,
//                         children: [
//                           pw.Text(
//                             "STEPHEN COLBERT",
//                             style: pw.TextStyle(
//                               fontSize: 20,
//                               fontWeight: pw.FontWeight.bold,
//                               color: PdfColors.white,
//                             ),
//                           ),
//                           pw.Text(
//                             "Front-end Developer",
//                             style: const pw.TextStyle(
//                               fontSize: 9,
//                               color: PdfColors.white,
//                             ),
//                           ),
//                           pw.SizedBox(height: 20),

//                           // CONTACT
//                           pw.Text(
//                             "CONTACT",
//                             style: pw.TextStyle(
//                               color: PdfColors.white,
//                               fontWeight: pw.FontWeight.bold,
//                               fontSize: 15,
//                             ),
//                           ),
//                           pw.SizedBox(height: 6),

//                           leftItemWithIcon(".", "21 Street, Texas USA"),
//                           leftItemWithIcon(".", "+324 4445678"),
//                           leftItemWithIcon(".", "info@yourdomain.com"),
//                           leftItemWithIcon(".", "www.yourdomain.com"),

//                           pw.SizedBox(height: 20),
//                           pw.Container(height: 2, color: PdfColors.white),
//                           pw.SizedBox(height: 20),

//                           // SKILLS
//                           pw.Text(
//                             "SKILLS",
//                             style: pw.TextStyle(
//                               color: PdfColors.white,
//                               fontWeight: pw.FontWeight.bold,
//                               fontSize: 15,
//                             ),
//                           ),
//                           pw.SizedBox(height: 6),
//                           skillBar("HTML", 0.8),
//                           skillBar("CSS", 0.7),
//                           skillBar("SASS", 0.9),
//                           skillBar("JS", 0.6),
//                           skillBar("JQUERY", 0.88),

//                           pw.SizedBox(height: 20),
//                           pw.Container(height: 2, color: PdfColors.white),
//                           pw.SizedBox(height: 20),

//                           // SOCIAL
//                           pw.Text(
//                             "SOCIAL",
//                             style: pw.TextStyle(
//                               color: PdfColors.white,
//                               fontWeight: pw.FontWeight.bold,
//                               fontSize: 15,
//                             ),
//                           ),
//                           pw.SizedBox(height: 6),

//                           leftItemWithIcon("f", "Yourname@facebook"),
//                           leftItemWithIcon("b", "Yourname@twitter"),
//                           leftItemWithIcon("y", "Yourname@youtube"),
//                           leftItemWithIcon("in", "Yourname@linkedin"),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               pw.SizedBox(width: 15),

//               // // Right Panel
//               // pw.Expanded(
//               //   child: pw.Padding(
//               //     padding: pw.EdgeInsets.symmetric(
//               //       vertical: 40,
//               //       horizontal: 20,
//               //     ),
//               //     child: pw.Column(
//               //       crossAxisAlignment: pw.CrossAxisAlignment.start,
//               //       children: [
//               //         sectionTitle("ABOUT US"),
//               //         pw.SizedBox(height: 10),
//               //         pw.Text(
//               //           "Lorem ipsum dolor sit amet consectetur adipisicing elit. "
//               //           "Perspiciatis illo fugit officiis distinctio culpa officia "
//               //           "totam atque exercitationem inventore repudiandae?",
//               //           style: const pw.TextStyle(fontSize: 12),
//               //         ),
//               //         pw.SizedBox(height: 20),
//               //         pw.Container(
//               //           height: 2,
//               //           color: PdfColor.fromHex("#AAE0F5"),
//               //         ),
//               //         pw.SizedBox(height: 20),

//               //         sectionTitle("WORK EXPERIENCE"),
//               //         timelineItem(
//               //           "2019 - 2020",
//               //           "Lorem ipsum dolor sit amet.",
//               //         ),
//               //         timelineItem(
//               //           "2020 - 2021",
//               //           "Lorem ipsum dolor sit amet.",
//               //         ),
//               //         timelineItem(
//               //           "2021 - Present",
//               //           "Lorem ipsum dolor sit amet.",
//               //         ),

//               //         pw.Container(
//               //           height: 2,
//               //           color: PdfColor.fromHex("#AAE0F5"),
//               //         ),
//               //         pw.SizedBox(height: 20),

//               //         sectionTitle("EDUCATION"),
//               //         timelineItem(
//               //           "2010 - 2021",
//               //           "Web Designing (Texas University)",
//               //         ),
//               //         timelineItem("2000 - 2010", "Texas International School"),

//               //         pw.Container(
//               //           height: 2,
//               //           color: PdfColor.fromHex("#AAE0F5"),
//               //         ),
//               //         pw.SizedBox(height: 20),

//               //         sectionTitle("HOBBY"),
//               //         pw.SizedBox(height: 10),

//               //         pw.Row(
//               //           // mainAxisAlignment: pw.MainAxisAlignment.,
//               //           children: [
//               //             hobbyCircle("Reading"),
//               //             pw.Container(
//               //               height: 2,
//               //               width: 20,
//               //               color: PdfColors.cyan900,
//               //             ),
//               //             hobbyCircle("Game"),
//               //             pw.Container(
//               //               height: 2,
//               //               width: 20,
//               //               color: PdfColors.cyan900,
//               //             ),
//               //             hobbyCircle("Music"),
//               //             pw.Container(
//               //               height: 2,
//               //               width: 20,
//               //               color: PdfColors.cyan900,
//               //             ),
//               //             hobbyCircle("Leaves"),
//               //           ],
//               //         ),
//               //            ],
//               //     ),
//               //   ),
//               // ),
//               pw.Expanded(
//                 child: pw.Padding(
//                   padding: pw.EdgeInsets.symmetric(
//                     vertical: 40,
//                     horizontal: 20,
//                   ),
//                   child: pw.Column(
//                     crossAxisAlignment: pw.CrossAxisAlignment.start,
//                     children: [
//                       sectionTitle("ABOUT US"),
//                       pw.SizedBox(height: 10),

//                       pw.Text(
//                         "Lorem ipsum dolor sit amet consectetur adipisicing elit. "
//                         "Perspiciatis illo fugit officiis distinctio culpa officia "
//                         "totam atque exercitationem inventore repudiandae?",
//                         style: const pw.TextStyle(
//                           fontSize: 12,
//                           lineSpacing: 1.2,
//                         ),
//                       ),
//                       pw.SizedBox(height: 20),
//                       pw.Container(
//                         height: 2,
//                         width: double.infinity,
//                         // color: PdfColors.white,
//                         color: PdfColor.fromHex("#AAE0F5"),
//                       ),
//                       pw.SizedBox(height: 20),
//                       sectionTitle("WORK EXPERIENCE"),

//                       pw.Row(
//                         children: [
//                           pw.Column(
//                             mainAxisAlignment: pw.MainAxisAlignment.center,
//                             crossAxisAlignment: pw.CrossAxisAlignment.center,
//                             children: [
//                               pw.Container(
//                                 width: 5,
//                                 height: 5,
//                                 margin: const pw.EdgeInsets.only(top: 3),
//                                 decoration: pw.BoxDecoration(
//                                   // color: PdfColors.cyan900,
//                                   color: PdfColor.fromHex("#AAE0F5"),
//                                   shape: pw.BoxShape.circle,
//                                 ),
//                               ),
//                               pw.Container(
//                                 width: 2,
//                                 height: 70,
//                                 margin: const pw.EdgeInsets.only(top: 3),
//                                 decoration: pw.BoxDecoration(
//                                   color: PdfColor.fromHex("#AAE0F5"),
//                                   // shape: pw.BoxShape.circle,
//                                 ),
//                               ),
//                               pw.Container(
//                                 width: 5,
//                                 height: 5,
//                                 margin: const pw.EdgeInsets.only(top: 3),
//                                 decoration: pw.BoxDecoration(
//                                   // color: PdfColors.cyan900,
//                                   shape: pw.BoxShape.circle,
//                                   color: PdfColor.fromHex("#AAE0F5"),
//                                 ),
//                               ),
//                               pw.Container(
//                                 width: 2,
//                                 height: 60,
//                                 margin: const pw.EdgeInsets.only(top: 3),
//                                 decoration: pw.BoxDecoration(
//                                   color: PdfColor.fromHex("#AAE0F5"),
//                                   // shape: pw.BoxShape.circle,
//                                 ),
//                               ),
//                               pw.Container(
//                                 width: 5,
//                                 height: 5,
//                                 margin: const pw.EdgeInsets.only(top: 3),
//                                 decoration: pw.BoxDecoration(
//                                   // color: PdfColors.cyan900,
//                                   shape: pw.BoxShape.circle,
//                                   color: PdfColor.fromHex("#AAE0F5"),
//                                 ),
//                               ),
//                               pw.Container(
//                                 width: 2,
//                                 height: 50,
//                                 margin: const pw.EdgeInsets.only(top: 3),
//                                 decoration: pw.BoxDecoration(
//                                   color: PdfColor.fromHex("#AAE0F5"),
//                                   // shape: pw.BoxShape.circle,
//                                 ),
//                               ),
//                             ],
//                           ),
//                           pw.Column(
//                             mainAxisAlignment: pw.MainAxisAlignment.start,
//                             children: [
//                               pw.SizedBox(height: 10),

//                               timelineItem(
//                                 "2019 - 2020",
//                                 "Lorem ipsum dolor sit amet.",
//                               ),
//                               pw.SizedBox(height: 10),
//                               timelineItem(
//                                 "2020 - 2021",
//                                 "Lorem ipsum dolor sit amet.",
//                               ),
//                               pw.SizedBox(height: 10),

//                               timelineItem(
//                                 "2021 - Present",
//                                 "Lorem ipsum dolor sit amet.",
//                               ),
//                               pw.SizedBox(height: 15),
//                             ],
//                           ),
//                         ],
//                       ),
//                       pw.Container(
//                         height: 2,
//                         width: double.infinity,
//                         // color: PdfColors.white,
//                         color: PdfColor.fromHex("#AAE0F5"),
//                       ),
//                       pw.SizedBox(height: 10),

//                       sectionTitle("EDUCATION"),
//                       pw.SizedBox(height: 10),

//                       pw.Row(
//                         children: [
//                           pw.Column(
//                             mainAxisAlignment: pw.MainAxisAlignment.start,
//                             crossAxisAlignment: pw.CrossAxisAlignment.start,
//                             children: [
//                               pw.Container(
//                                 width: 5,
//                                 height: 5,
//                                 margin: const pw.EdgeInsets.only(top: 3),
//                                 decoration: pw.BoxDecoration(
//                                   // color: PdfColors.cyan900,
//                                   color: PdfColor.fromHex("#AAE0F5"),
//                                   shape: pw.BoxShape.circle,
//                                 ),
//                               ),
//                               pw.Container(
//                                 width: 2,
//                                 height: 55,
//                                 margin: const pw.EdgeInsets.only(top: 3),
//                                 decoration: pw.BoxDecoration(
//                                   color: PdfColor.fromHex("#AAE0F5"),
//                                   // shape: pw.BoxShape.circle,
//                                 ),
//                               ),
//                               pw.Container(
//                                 width: 5,
//                                 height: 5,
//                                 margin: const pw.EdgeInsets.only(top: 3),
//                                 decoration: pw.BoxDecoration(
//                                   // color: PdfColors.cyan900,
//                                   shape: pw.BoxShape.circle,
//                                   color: PdfColor.fromHex("#AAE0F5"),
//                                 ),
//                               ),
//                               pw.Container(
//                                 width: 2,
//                                 height: 50,
//                                 margin: const pw.EdgeInsets.only(top: 3),
//                                 decoration: pw.BoxDecoration(
//                                   color: PdfColor.fromHex("#AAE0F5"),
//                                   // shape: pw.BoxShape.circle,
//                                 ),
//                               ),
//                             ],
//                           ),
//                           pw.Column(
//                             mainAxisAlignment: pw.MainAxisAlignment.start,
//                             children: [
//                               // pw.SizedBox(height: 10),
//                               timelineItem(
//                                 "2010 - 2021",
//                                 "Web Designing (Texas University)",
//                               ),
//                               timelineItem(
//                                 "2000 - 2010",
//                                 "Texas International School",
//                               ),

//                               // pw.SizedBox(height: 15),
//                             ],
//                           ),
//                         ],
//                       ),
//                       pw.SizedBox(height: 10),
//                       pw.Container(
//                         height: 2,
//                         width: double.infinity,
//                         // color: PdfColors.white,
//                         color: PdfColor.fromHex("#AAE0F5"),
//                       ),
//                       pw.SizedBox(height: 10),
//                       sectionTitle("HOBBY"),
//                       pw.SizedBox(height: 10),

//                       pw.Row(
//                         // mainAxisAlignment: pw.MainAxisAlignment.,
//                         children: [
//                           hobbyCircle("Reading"),
//                           pw.Container(
//                             height: 2,
//                             width: 20,
//                             color: PdfColors.cyan900,
//                           ),
//                           hobbyCircle("Game"),
//                           pw.Container(
//                             height: 2,
//                             width: 20,
//                             color: PdfColors.cyan900,
//                           ),
//                           hobbyCircle("Music"),
//                           pw.Container(
//                             height: 2,
//                             width: 20,
//                             color: PdfColors.cyan900,
//                           ),
//                           hobbyCircle("Leaves"),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );

//     return pdf.save();
//   }

//   // Helpers
//   static pw.Widget sectionTitle(String text) => pw.Padding(
//     padding: const pw.EdgeInsets.only(bottom: 4),
//     child: pw.Text(
//       text,
//       style: pw.TextStyle(
//         color: PdfColor.fromHex("#AAE0F5"),
//         fontWeight: pw.FontWeight.bold,
//         fontSize: 16,
//       ),
//     ),
//   );

//   static pw.Widget timelineItem(String year, String title) {
//     return pw.Padding(
//       padding: const pw.EdgeInsets.symmetric(vertical: 4),
//       child: pw.Row(
//         crossAxisAlignment: pw.CrossAxisAlignment.start,
//         children: [
//           // pw.Container(
//           //   width: 5,
//           //   height: 5,
//           //   margin: const pw.EdgeInsets.only(top: 3),
//           //   decoration: const pw.BoxDecoration(
//           //     color: PdfColors.cyan900,
//           //     shape: pw.BoxShape.circle,
//           //   ),
//           // ),
//           pw.SizedBox(width: 6),
//           pw.Column(
//             crossAxisAlignment: pw.CrossAxisAlignment.start,
//             children: [
//               pw.Text(
//                 year,
//                 style: pw.TextStyle(fontSize: 12, color: PdfColors.grey700),
//               ),
//               pw.SizedBox(height: 6),

//               pw.Text(
//                 title,
//                 style: pw.TextStyle(
//                   fontSize: 12,
//                   fontWeight: pw.FontWeight.bold,
//                   color: PdfColors.grey700,
//                 ),
//               ),
//               pw.SizedBox(height: 2),
//               pw.Text(
//                 "Lorem ipsum dolor sit amet consectetur adipisicing\n elit. Nostrum, voluptatibus!",
//                 style: const pw.TextStyle(fontSize: 9),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   static pw.Widget skillBar(String skill, double value) {
//     return pw.Padding(
//       padding: const pw.EdgeInsets.symmetric(vertical: 2),
//       child: pw.Column(
//         crossAxisAlignment: pw.CrossAxisAlignment.start,
//         children: [
//           pw.Text(
//             skill,
//             style: const pw.TextStyle(color: PdfColors.white, fontSize: 10),
//           ),
//           pw.SizedBox(height: 6),

//           pw.LinearProgressIndicator(
//             value: value,
//             backgroundColor: PdfColor.fromInt(0xff05ADE7),
//             valueColor: PdfColors.white,
//             minHeight: 4,
//           ),
//         ],
//       ),
//     );
//   }

//   static pw.Widget hobbyCircle(String text) {
//     return pw.Container(
//       width: 50,
//       height: 50,
//       alignment: pw.Alignment.center,
//       decoration: pw.BoxDecoration(
//         border: pw.Border.all(color: PdfColors.cyan900, width: 1),
//         shape: pw.BoxShape.circle,
//       ),
//       child: pw.Text(
//         text,
//         style: const pw.TextStyle(fontSize: 11, color: PdfColors.cyan900),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Resume PDF Generator"),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.print),
//             onPressed: () async {
//               final pdfBytes = await _generatePdf();
//               await Printing.layoutPdf(onLayout: (format) async => pdfBytes);
//             },
//           ),
//         ],
//       ),
//       body: const Center(
//         child: Text(
//           "Preview of Resume\nPress Print Icon to generate PDF",
//           textAlign: TextAlign.center,
//         ),
//       ),
//     );
//   }
// }

import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class Pdf4Screen extends StatelessWidget {
  Pdf4Screen({super.key});

  // ================= PDF CODE (as it is) ==================
  Future<Uint8List> _generatePdf() async {
    final pdf = pw.Document();

    final profileImage = pw.MemoryImage(
      (await rootBundle.load('images/1.jpg')).buffer.asUint8List(),
    );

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
                              fontSize: 10,
                              color: PdfColors.white,
                            ),
                          ),
                          pw.SizedBox(height: 20),
                          pw.Text(
                            "CONTACT",
                            style: pw.TextStyle(
                              fontSize: 15,
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColors.white,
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
                          pw.Text(
                            "SKILLS",
                            style: pw.TextStyle(
                              fontSize: 15,
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColors.white,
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
                          pw.Text(
                            "SOCIAL",
                            style: pw.TextStyle(
                              fontSize: 15,
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColors.white,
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
              // Right Panel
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
                        color: PdfColor.fromHex("#AAE0F5"),
                      ),
                      pw.SizedBox(height: 20),
                      sectionTitle("WORK EXPERIENCE"),

                      // pw.Row(
                      //   children: [
                      //     pw.Column(
                      //       children: [
                      //         pw.Container(
                      //           height: 10,
                      //           width: 10,
                      //           decoration: pw.BoxDecoration(
                      //             borderRadius: pw.BorderRadius.circular(5),
                      //             color: PdfColor.fromHex("lightBlueAccent"),
                      //           ),
                      //         ),
                      //         pw.Container(
                      //           height: 30,
                      //           width: 2,
                      //           decoration: pw.BoxDecoration(
                      //             // borderRadius: BorderRadius.circular(5),
                      //             // color: Colors.lightBlueAccent,
                      //             color: PdfColor.fromHex("lightBlueAccent"),
                      //           ),
                      //         ),
                      //         pw.Container(
                      //           height: 10,
                      //           width: 10,
                      //           decoration: pw.BoxDecoration(
                      //             borderRadius: pw.BorderRadius.circular(5),
                      //             // color: Colors.lightBlueAccent,
                      //             color: PdfColor.fromHex("lightBlueAccent"),
                      //           ),
                      //         ),
                      //         pw.Container(
                      //           height: 20,
                      //           width: 2,
                      //           decoration: pw.BoxDecoration(
                      //             // borderRadius: BorderRadius.circular(5),
                      //             // color: Colors.lightBlueAccent,
                      //             color: PdfColor.fromHex("lightBlueAccent"),
                      //           ),
                      //         ),
                      //         pw.Container(
                      //           height: 10,
                      //           width: 10,
                      //           decoration: pw.BoxDecoration(
                      //             borderRadius: pw.BorderRadius.circular(5),
                      //             // color: Colors.lightBlueAccent,
                      //             color: PdfColor.fromHex("lightBlueAccent"),
                      //           ),
                      //         ),
                      //         pw.Container(
                      //           height: 50,
                      //           width: 2,
                      //           decoration: pw.BoxDecoration(
                      //             // borderRadius: BorderRadius.circular(5),
                      //             // color: Colors.lightBlueAccent,
                      //             color: PdfColor.fromHex("lightBlueAccent"),
                      //           ),
                      //         ),
                      //       ],
                      //     ),
                      //     pw.Column(
                      //       children: [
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
                      //       ],
                      //     ),
                      //   ],
                      // ),

                      // const SizedBox(height: 20),
                      timelineItem(
                        "2019 - 2020",
                        "Lorem ipsum dolor sit amet.",
                      ),
                      timelineItem(
                        "2020 - 2021",
                        "Lorem ipsum dolor sit amet.",
                      ),
                      timelineItem(
                        "2021 - Present",
                        "Lorem ipsum dolor sit amet.",
                      ),
                      pw.Container(
                        height: 2,
                        color: PdfColor.fromHex("#AAE0F5"),
                      ),
                      pw.SizedBox(height: 20),
                      sectionTitle("EDUCATION"),
                      timelineItem(
                        "2010 - 2021",
                        "Web Designing (Texas University)",
                      ),
                      timelineItem("2000 - 2010", "Texas International School"),
                      pw.Container(
                        height: 2,
                        color: PdfColor.fromHex("#AAE0F5"),
                      ),
                      pw.SizedBox(height: 20),
                      sectionTitle("HOBBY"),
                      pw.SizedBox(height: 10),
                      pw.Row(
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

  static pw.Widget sectionTitle(String text) => pw.Padding(
    padding: const pw.EdgeInsets.only(bottom: 4),
    child: pw.Text(
      text,
      style: pw.TextStyle(
        color: PdfColor.fromHex("#0A91C3"),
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
          pw.SizedBox(width: 6),
          pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                year,
                style: pw.TextStyle(fontSize: 12, color: PdfColors.grey700),
              ),
              pw.SizedBox(height: 4),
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
              pw.SizedBox(height: 10),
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
      width: 60,
      height: 60,
      alignment: pw.Alignment.center,
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.cyan900, width: 2),
        shape: pw.BoxShape.circle,
      ),
      child: pw.Text(
        text,
        style: const pw.TextStyle(fontSize: 12, color: PdfColors.cyan900),
      ),
    );
  }

  // ================= FLUTTER UI (same design) ==================
  Widget _buildResumeUI() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left Panel
        Flexible(
          child: Container(
            width: 250,
            color: const Color(0xFF0A91C3),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(
                  "images/1.jpg",
                  width: 250,
                  height: 170,
                  fit: BoxFit.cover,
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "STEPHEN COLBERT",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const Text(
                        "Front-end Developer",
                        style: TextStyle(fontSize: 9, color: Colors.white),
                      ),
                      const SizedBox(height: 20),
                      _sectionTitle("CONTACT"),
                      _leftItemWithIcon(".", "21 Street, Texas USA"),
                      _leftItemWithIcon(".", "+324 4445678"),
                      _leftItemWithIcon(".", "info@yourdomain.com"),
                      _leftItemWithIcon(".", "www.yourdomain.com"),
                      const SizedBox(height: 20),
                      Container(height: 2, color: Colors.white),
                      const SizedBox(height: 20),
                      _sectionTitle("SKILLS"),
                      _skillBar("HTML", 0.8),
                      _skillBar("CSS", 0.7),
                      _skillBar("SASS", 0.9),
                      _skillBar("JS", 0.6),
                      _skillBar("JQUERY", 0.88),
                      const SizedBox(height: 20),
                      Container(height: 2, color: Colors.white),
                      const SizedBox(height: 20),
                      _sectionTitle("SOCIAL"),
                      _leftItemWithIcon("f", "Yourname@facebook"),
                      _leftItemWithIcon("b", "Yourname@twitter"),
                      _leftItemWithIcon("y", "Yourname@youtube"),
                      _leftItemWithIcon("in", "Yourname@linkedin"),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 15),
        // Right Panel
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _section1Title("ABOUT US"),
                const SizedBox(height: 10),
                const Text(
                  "Lorem ipsum dolor sit amet consectetur adipisicing elit. "
                  "Perspiciatis illo fugit officiis distinctio culpa officia "
                  "totam atque exercitationem inventore repudiandae?",
                  style: TextStyle(fontSize: 12, height: 1.4),
                ),
                const SizedBox(height: 20),
                Container(height: 2, color: Color(0xFFAAE0F5)),
                const SizedBox(height: 20),
                _section1Title("WORK EXPERIENCE"),
                Row(
                  children: [
                    Column(
                      children: [
                        Container(
                          height: 10,
                          width: 10,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            color: Colors.lightBlueAccent,
                          ),
                        ),
                        Container(
                          height: 60,
                          width: 2,
                          decoration: BoxDecoration(
                            // borderRadius: BorderRadius.circular(5),
                            color: Colors.lightBlueAccent,
                          ),
                        ),
                        Container(
                          height: 10,
                          width: 10,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            color: Colors.lightBlueAccent,
                          ),
                        ),
                        Container(
                          height: 70,
                          width: 2,
                          decoration: BoxDecoration(
                            // borderRadius: BorderRadius.circular(5),
                            color: Colors.lightBlueAccent,
                          ),
                        ),
                        Container(
                          height: 10,
                          width: 10,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            color: Colors.lightBlueAccent,
                          ),
                        ),
                        Container(
                          height: 50,
                          width: 2,
                          decoration: BoxDecoration(
                            // borderRadius: BorderRadius.circular(5),
                            color: Colors.lightBlueAccent,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        _timelineItem(
                          "2019 - 2020",
                          "Lorem ipsum dolor sit amet.",
                        ),
                        _timelineItem(
                          "2020 - 2021",
                          "Lorem ipsum dolor sit amet.",
                        ),
                        _timelineItem(
                          "2021 - Present",
                          "Lorem ipsum dolor sit amet.",
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Container(height: 2, color: Color(0xFFAAE0F5)),
                const SizedBox(height: 20),
                _section1Title("EDUCATION"),
                Row(
                  children: [
                    Column(
                      children: [
                        Container(
                          height: 10,
                          width: 10,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            color: Colors.lightBlueAccent,
                          ),
                        ),
                        Container(
                          height: 70,
                          width: 2,
                          decoration: BoxDecoration(
                            // borderRadius: BorderRadius.circular(5),
                            color: Colors.lightBlueAccent,
                          ),
                        ),
                        Container(
                          height: 10,
                          width: 10,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            color: Colors.lightBlueAccent,
                          ),
                        ),
                        Container(
                          height: 50,
                          width: 2,
                          decoration: BoxDecoration(
                            // borderRadius: BorderRadius.circular(5),
                            color: Colors.lightBlueAccent,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        _timelineItem(
                          "2010 - 2021",
                          "Web Designing (Texas University)",
                        ),
                        _timelineItem(
                          "2000 - 2010",
                          "Texas International School",
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                Container(height: 2, color: Color(0xFFAAE0F5)),
                const SizedBox(height: 20),
                _section1Title("HOBBY"),
                const SizedBox(height: 10),
                Wrap(
                  children: [
                    _hobbyCircle("Reading"),
                    const SizedBox(width: 20),
                    _hobbyCircle("Game"),
                    const SizedBox(width: 20),
                    _hobbyCircle("Music"),
                    const SizedBox(width: 20),
                    _hobbyCircle("Leaves"),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ================= FLUTTER HELPERS ==================
  static Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ),
    );
  }

  static Widget _section1Title(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Flexible(
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.cyan,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
    );
  }

  static Widget _leftItemWithIcon(String icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Text(icon, style: const TextStyle(color: Colors.white, fontSize: 12)),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: Colors.white, fontSize: 9),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _skillBar(String skill, double value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            skill,
            style: const TextStyle(color: Colors.white, fontSize: 10),
          ),
          const SizedBox(height: 6),
          LinearProgressIndicator(
            value: value,
            backgroundColor: Color(0xff05ADE7),
            valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
            minHeight: 4,
          ),
        ],
      ),
    );
  }

  static Widget _timelineItem(String year, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(width: 6),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                year,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
              const SizedBox(height: 6),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 2),
              const Text(
                "Lorem ipsum dolor sit amet consectetur adipisicing\n elit. Nostrum, voluptatibus!",
                style: TextStyle(fontSize: 9),
              ),
            ],
          ),
        ],
      ),
    );
  }

  static Widget _hobbyCircle(String text) {
    return Flexible(
      child: Container(
        width: 70,
        height: 70,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: Border.all(color: Color(0xFF0A91C3), width: 2),
          shape: BoxShape.circle,
        ),

        child: Flexible(
          child: Text(
            text,
            style: const TextStyle(fontSize: 12, color: Color(0xFF0A91C3)),
          ),
        ),
      ),
    );
  }

  // ================= BUILD ==================
  @override
  Widget build(BuildContext context) {
    // var s = MediaQuery.of(context).size;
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
      body: SingleChildScrollView(
        child: _buildResumeUI(), // 👈 Same UI as PDF
      ),
    );
  }
}
