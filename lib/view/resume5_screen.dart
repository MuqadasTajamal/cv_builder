// import 'dart:typed_data';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart' show rootBundle;
// import 'package:pdf/pdf.dart';
// import 'package:pdf/widgets.dart' as pw;
// import 'package:printing/printing.dart';

// class Resum extends StatefulWidget {
//   const Resum({super.key});
//   @override
//   State<Resum> createState() => _ResumState();
// }

// class _ResumState extends State<Resum> {
//   // Path to your image asset (place converted_image.png into assets/images/)
//   final String _photoAsset = 'images/b.png';

//   Future<Uint8List> _generatePdfBytes() async {
//     final doc = pw.Document();

//     // load image bytes from assets
//     final imageData = await rootBundle.load(_photoAsset);
//     final pwImage = pw.MemoryImage(imageData.buffer.asUint8List());

//     // Page container with rounded border to mimic the screenshot
//     doc.addPage(
//       pw.MultiPage(
//         pageFormat: PdfPageFormat.a4,
//         margin: const pw.EdgeInsets.all(20),
//         build: (pw.Context context) {
//           return [
//             //     child:
//             pw.Row(
//               crossAxisAlignment: pw.CrossAxisAlignment.start,
//               children: [
//                 // Left sidebar
//                 pw.Container(
//                   width: 200,
//                   padding: const pw.EdgeInsets.only(left: 50, top: 30),
//                   decoration: pw.BoxDecoration(
//                     color: PdfColor.fromInt(
//                       0xFFEFF4F8,
//                     ), // light blue-ish (adjust if desired)
//                     borderRadius: const pw.BorderRadius.only(
//                       topLeft: pw.Radius.circular(6),
//                       bottomLeft: pw.Radius.circular(6),
//                     ),
//                   ),
//                   child: pw.Column(
//                     crossAxisAlignment: pw.CrossAxisAlignment.center,
//                     children: [
//                       // Photo
//                       pw.Container(
//                         width: 84,
//                         height: 84,
//                         decoration: pw.BoxDecoration(
//                           borderRadius: const pw.BorderRadius.all(
//                             pw.Radius.circular(6),
//                           ),
//                           border: pw.Border.all(color: PdfColors.grey500),
//                           image: pw.DecorationImage(
//                             image: pwImage,
//                             fit: pw.BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                       pw.SizedBox(height: 12),

//                       // Contact block
//                       pw.Align(
//                         alignment: pw.Alignment.center,
//                         child: pw.Text(
//                           "CONTACT",
//                           style: pw.TextStyle(
//                             fontSize: 10,
//                             fontWeight: pw.FontWeight.bold,
//                             color: PdfColors.grey900,
//                           ),
//                         ),
//                       ),
//                       pw.SizedBox(height: 6),
//                       pw.Text(
//                         "311 Elm Avenue\nRiverton, WA 98122\n(555) 123-4567\nkristi.laar@mail.com",
//                         style: const pw.TextStyle(fontSize: 9),
//                       ),
//                       pw.SizedBox(height: 10),
//                       //  const SizedBox(height: 10),
//                       pw.Container(
//                         height: 2,
//                         width: 300,
//                         color: PdfColor.fromHex("3D3DAE1"),
//                       ),
//                       pw.SizedBox(height: 10),

//                       // Communication
//                       pw.Align(
//                         alignment: pw.Alignment.center,
//                         child: pw.Text(
//                           "COMMUNICATION",
//                           style: pw.TextStyle(
//                             fontSize: 10,
//                             fontWeight: pw.FontWeight.bold,
//                             color: PdfColors.grey900,
//                           ),
//                         ),
//                       ),
//                       pw.SizedBox(height: 6),
//                       pw.Text(
//                         "I have received several awards for outstanding service and patient communication while working in clinical settings.",
//                         style: const pw.TextStyle(fontSize: 9),
//                       ),
//                       pw.SizedBox(height: 10),
//                       pw.Container(
//                         height: 2,
//                         width: 300,
//                         color: PdfColor.fromHex("3D3DAE1"),
//                       ),
//                       pw.SizedBox(height: 10),

//                       // Leadership
//                       pw.Align(
//                         alignment: pw.Alignment.center,
//                         child: pw.Text(
//                           "LEADERSHIP",
//                           style: pw.TextStyle(
//                             fontSize: 10,
//                             fontWeight: pw.FontWeight.bold,
//                             color: PdfColors.grey900,
//                           ),
//                         ),
//                       ),
//                       pw.SizedBox(height: 6),
//                       pw.Text(
//                         "Recognized for outstanding leadership during crisis and day-to-day clinical supervision.",
//                         style: const pw.TextStyle(fontSize: 9),
//                       ),
//                     ],
//                   ),
//                 ),

//                 pw.SizedBox(width: 18),

//                 // Right main content
//                 pw.Expanded(
//                   child: pw.Column(
//                     crossAxisAlignment: pw.CrossAxisAlignment.start,
//                     children: [
//                       // Name and Title (top)
//                       pw.Row(
//                         crossAxisAlignment: pw.CrossAxisAlignment.start,
//                         children: [
//                           pw.Expanded(
//                             child: pw.Column(
//                               crossAxisAlignment: pw.CrossAxisAlignment.start,
//                               children: [
//                                 pw.Text(
//                                   "KRISTI",
//                                   style: pw.TextStyle(
//                                     letterSpacing: 1.5,
//                                     fontSize: 30,
//                                     fontWeight: pw.FontWeight.bold,
//                                   ),
//                                 ),
//                                 pw.Text(
//                                   "LAAR",
//                                   style: pw.TextStyle(
//                                     fontSize: 20,
//                                     color: PdfColor.fromHex("#606D7A"),
//                                     fontWeight: pw.FontWeight.bold,
//                                     letterSpacing: 2,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           // optional small divider line on top right area
//                           pw.Container(
//                             height: 40,
//                             width: 1,
//                             color: PdfColors.grey300,
//                           ),
//                         ],
//                       ),

//                       pw.SizedBox(height: 6),

//                       pw.Text(
//                         "REGISTERED NURSE",
//                         style: pw.TextStyle(
//                           fontSize: 17,
//                           color: PdfColors.grey700,
//                         ),
//                       ),
//                       pw.Divider(),

//                       // Education
//                       pw.Text(
//                         "EDUCATION",
//                         style: pw.TextStyle(
//                           fontSize: 14,
//                           fontWeight: pw.FontWeight.bold,
//                           color: PdfColors.grey900,
//                         ),
//                       ),
//                       pw.SizedBox(height: 6),
//                       pw.Text(
//                         "Bellevue College, Seattle, WA\nBachelor of Science in Nursing",
//                         style: const pw.TextStyle(fontSize: 11),
//                       ),
//                       pw.SizedBox(height: 10),
//                       pw.Container(
//                         height: 2,
//                         width: 300,
//                         color: PdfColor.fromHex("3D3DAE1"),
//                       ),
//                       pw.SizedBox(height: 10),

//                       // Experience
//                       pw.Text(
//                         "EXPERIENCE",
//                         style: pw.TextStyle(
//                           fontSize: 14,
//                           fontWeight: pw.FontWeight.bold,
//                           color: PdfColors.grey900,
//                         ),
//                       ),
//                       pw.SizedBox(height: 6),
//                       pw.Text(
//                         "Registered Nurse | Providence St. Joseph's | 2018 - Present",
//                         style: const pw.TextStyle(fontSize: 11),
//                       ),
//                       pw.Text(
//                         "Provide direct patient care, coordinate with interdisciplinary teams, and manage clinical documentation.",
//                         style: const pw.TextStyle(fontSize: 11),
//                       ),
//                       pw.SizedBox(height: 8),
//                       pw.Text(
//                         "Registered Nurse | Harborview Medical | 2015 - 2018",
//                         style: const pw.TextStyle(fontSize: 11),
//                       ),
//                       pw.Text(
//                         "Assisted surgeons and attended to emergency cases, administered medications and provided patient education.",
//                         style: const pw.TextStyle(fontSize: 11),
//                       ),
//                       pw.SizedBox(height: 10),
//                       pw.Container(
//                         height: 2,
//                         width: 300,
//                         color: PdfColor.fromHex("3D3DAE1"),
//                       ),
//                       pw.SizedBox(height: 10),

//                       // References
//                       pw.Text(
//                         "REFERENCES",
//                         style: pw.TextStyle(
//                           fontSize: 14,
//                           fontWeight: pw.FontWeight.bold,
//                           color: PdfColors.grey900,
//                         ),
//                       ),
//                       pw.SizedBox(height: 6),
//                       pw.Text(
//                         "Available upon request",
//                         style: const pw.TextStyle(fontSize: 11),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),

//             //   ),

//             // ),
//           ];
//         },
//       ),
//     );

//     return doc.save();
//   }

//   // Flutter-side preview UI that mirrors PDF layout
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Resume Preview (Kristi Laar)'),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.print),
//             // onPressed: () {
//             //   print(_generatePdfBytes);
//             //   // _generatePdfBytes
//             // },
//             onPressed: () async {
//               final bytes = await _generatePdfBytes();
//               await Printing.layoutPdf(onLayout: (_) async => bytes);
//             },
//             // onPressed: () async {
//             //   // show system print preview & send PDF bytes
//             //   final bytes = await _generatePdfBytes();
//             //   await Printing.layoutPdf(onLayout: (format) async => bytes);
//             // },
//           ),
//         ],
//       ),
//       body: SingleChildScrollView(
//         // padding: const EdgeInsets.all(16),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Left sidebar (Flutter UI)
//             Container(
//               width: 200,
//               padding: const EdgeInsets.only(top: 50, left: 70),
//               decoration: BoxDecoration(
//                 color: const Color(
//                   0xFFEFF4F8,
//                 ), // light blue similar to screenshot
//                 borderRadius: const BorderRadius.only(
//                   topLeft: Radius.circular(6),
//                   bottomLeft: Radius.circular(6),
//                 ),
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Photo
//                   Container(
//                     width: 90,
//                     height: 90,
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(6),
//                       border: Border.all(color: Colors.grey.shade300),
//                       image: DecorationImage(
//                         image: AssetImage(_photoAsset),
//                         fit: BoxFit.cover,
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 20),

//                   // CONTACT
//                   Align(
//                     alignment: Alignment.centerLeft,
//                     child: Text(
//                       "CONTACT",
//                       style: TextStyle(
//                         fontSize: 14,
//                         // fontWeight: FontWeight.bold,
//                         color: Colors.grey.shade900,
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 6),
//                   const Text(
//                     "311 Elm Avenue\nRiverton, WA 98122\n(555) 123-4567\nkristi.laar@mail.com",
//                     style: TextStyle(fontSize: 10),
//                   ),
//                   const SizedBox(height: 20),
//                   Container(
//                     height: 2,
//                     width: double.infinity,
//                     color: Color(0xffD3DAE1),
//                   ),
//                   const SizedBox(height: 10),

//                   Align(
//                     alignment: Alignment.centerLeft,
//                     child: Text(
//                       "COMMUNICATION",
//                       style: TextStyle(
//                         fontSize: 14,
//                         // fontWeight: FontWeight.bold,
//                         color: Colors.grey.shade900,
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 6),
//                   const Text(
//                     "I have received several awards for outstanding service and patient communication while working in clinical settings.",
//                     style: TextStyle(fontSize: 10),
//                   ),
//                   const SizedBox(height: 20),
//                   Container(
//                     height: 2,
//                     width: double.infinity,
//                     color: Color(0xffD3DAE1),
//                   ),
//                   const SizedBox(height: 10),

//                   Align(
//                     alignment: Alignment.centerLeft,
//                     child: Text(
//                       "LEADERSHIP",
//                       style: TextStyle(
//                         fontSize: 11,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.grey.shade900,
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 6),
//                   const Text(
//                     "Recognized for outstanding leadership during crisis and day-to-day clinical supervision.",
//                     style: TextStyle(fontSize: 10),
//                   ),

//                   SizedBox(height: 100),
//                 ],
//               ),
//             ),

//             const SizedBox(width: 18),

//             // Right main content
//             Expanded(
//               child: Padding(
//                 padding: const EdgeInsets.only(right: 60),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // Name block
//                     Row(
//                       children: [
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: const [
//                               Text(
//                                 "KRISTI",
//                                 style: TextStyle(
//                                   fontSize: 30,
//                                   letterSpacing: 2,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                               Text(
//                                 "LAAR",
//                                 style: TextStyle(
//                                   fontSize: 30,
//                                   letterSpacing: 2,
//                                   color: Color(0xff8DA7BC),
//                                   fontWeight: FontWeight.bold,
//                                   // letterSpacing: 1.2,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),

//                         // Container(
//                         //   width: 1,
//                         //   height: 40,
//                         //   color: Colors.grey.shade300,
//                         // ),
//                       ],
//                     ),
//                     const SizedBox(height: 10),
//                     Container(
//                       height: 2,
//                       width: double.infinity,
//                       color: Color(0xffD3DAE1),
//                     ),
//                     const SizedBox(height: 10),

//                     Text(
//                       "REGISTERED NURSE",
//                       style: TextStyle(
//                         fontSize: 17,
//                         color: Colors.grey.shade700,
//                       ),
//                     ),
//                     // const Divider(),
//                     const SizedBox(height: 20),

//                     // Education
//                     const Text(
//                       "EDUCATION",
//                       style: TextStyle(
//                         fontSize: 14,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const SizedBox(height: 6),
//                     const Text(
//                       "Bellevue College, Seattle, WA\nBachelor of Science in Nursing",
//                       style: TextStyle(fontSize: 11),
//                     ),
//                     const SizedBox(height: 20),

//                     Container(
//                       height: 2,
//                       width: double.infinity,
//                       color: Color(0xffD3DAE1),
//                     ),
//                     const SizedBox(height: 10),

//                     // Experience
//                     const Text(
//                       "EXPERIENCE",
//                       style: TextStyle(
//                         fontSize: 14,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const SizedBox(height: 6),
//                     const Text(
//                       "Registered Nurse | Providence St. Joseph's | 2018 - Present",
//                       style: TextStyle(fontSize: 11),
//                     ),
//                     const Text(
//                       "Provide direct patient care, coordinate with teams, and manage clinical documentation.",
//                       style: TextStyle(fontSize: 11),
//                     ),
//                     const SizedBox(height: 8),
//                     const Text(
//                       "Registered Nurse | Harborview Medical | 2015 - 2018",
//                       style: TextStyle(fontSize: 11),
//                     ),
//                     const Text(
//                       "Assisted surgeons and attended to emergency cases, administered medications and provided patient education.",
//                       style: TextStyle(fontSize: 11),
//                     ),
//                     const SizedBox(height: 20),

//                     Container(
//                       height: 2,
//                       width: double.infinity,
//                       color: Color(0xffD3DAE1),
//                     ),
//                     const SizedBox(height: 10),

//                     // References
//                     const Text(
//                       "REFERENCES",
//                       style: TextStyle(
//                         fontSize: 14,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const SizedBox(height: 6),
//                     const Text(
//                       "Available upon request",
//                       style: TextStyle(fontSize: 11),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );

//   }
// }

// // import 'dart:typed_data';
// // import 'package:flutter/material.dart';
// // import 'package:flutter/services.dart' show rootBundle;
// // import 'package:pdf/pdf.dart';
// // import 'package:pdf/widgets.dart' as pw;
// // import 'package:printing/printing.dart';

// // class Resume2Screen extends StatefulWidget {
// //   const Resume2Screen({super.key});
// //   @override
// //   State<Resume2Screen> createState() => _Resume2ScreenState();
// // }

// // class _Resume2ScreenState extends State<Resume2Screen> {
// //   final String _photoAsset = 'images/b.png';

// //   Future<Uint8List> _generatePdfBytes() async {
// //     final pdf = pw.Document();

// //     final imageData = await rootBundle.load(_photoAsset);
// //     final pwImage = pw.MemoryImage(imageData.buffer.asUint8List());

// //     pdf.addPage(
// //       pw.MultiPage(
// //         pageFormat: PdfPageFormat.a4,
// //         margin: const pw.EdgeInsets.all(20),
// //         build: (context) => [
// //           pw.Row(
// //             crossAxisAlignment: pw.CrossAxisAlignment.start,
// //             children: [
// //               // Left Sidebar
// //               pw.Container(
// //                 width: 140,
// //                 padding: const pw.EdgeInsets.only(left: 40, top: 30),
// //                 color: PdfColor.fromHex("#EFF4F8"),
// //                 child: pw.Column(
// //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
// //                   children: [
// //                     pw.Container(
// //                       width: 84,
// //                       height: 84,
// //                       decoration: pw.BoxDecoration(
// //                         border: pw.Border.all(
// //                           color: PdfColor.fromHex("#CCD1DD"),
// //                         ),
// //                         // borderRadius: const pw.BorderRadius.all(
// //                         //   // pw.Radius.circular(6),
// //                         // ),
// //                         image: pw.DecorationImage(
// //                           image: pwImage,
// //                           fit: pw.BoxFit.contain,
// //                         ),
// //                       ),
// //                     ),
// //                     pw.SizedBox(height: 12),
// //                     pw.Text(
// //                       "CONTACT",
// //                       style: pw.TextStyle(
// //                         fontSize: 10,
// //                         fontWeight: pw.FontWeight.bold,
// //                       ),
// //                     ),
// //                     pw.Text(
// //                       "311 Elm Avenue\nRiverton, WA 98122\n(555) 123-4567\nkristi.laar@mail.com",
// //                       style: const pw.TextStyle(fontSize: 9),
// //                     ),
// //                     pw.SizedBox(height: 10),
// //                     pw.Text(
// //                       "COMMUNICATION",
// //                       style: pw.TextStyle(
// //                         fontSize: 10,
// //                         fontWeight: pw.FontWeight.bold,
// //                       ),
// //                     ),
// //                     pw.Text(
// //                       "I have received several awards for outstanding service and patient communication while working in clinical settings.",
// //                       style: const pw.TextStyle(fontSize: 9),
// //                     ),
// //                     pw.SizedBox(height: 10),
// //                     pw.Text(
// //                       "LEADERSHIP",
// //                       style: pw.TextStyle(
// //                         fontSize: 10,
// //                         fontWeight: pw.FontWeight.bold,
// //                       ),
// //                     ),
// //                     pw.Text(
// //                       "Recognized for outstanding leadership during crisis and day-to-day clinical supervision.",
// //                       style: const pw.TextStyle(fontSize: 9),
// //                     ),
// //                   ],
// //                 ),
// //               ),

// //               pw.SizedBox(width: 18),

// //               // Right Content
// //               pw.Expanded(
// //                 child: pw.Column(
// //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
// //                   children: [
// //                     pw.Text(
// //                       "KRISTI",
// //                       style: pw.TextStyle(
// //                         fontSize: 20,
// //                         fontWeight: pw.FontWeight.bold,
// //                       ),
// //                     ),
// //                     pw.Text(
// //                       "LAAR",
// //                       style: pw.TextStyle(
// //                         fontSize: 20,
// //                         fontWeight: pw.FontWeight.bold,
// //                         letterSpacing: 1.2,
// //                       ),
// //                     ),
// //                     pw.SizedBox(height: 6),
// //                     pw.Text(
// //                       "REGISTERED NURSE",
// //                       style: pw.TextStyle(
// //                         fontSize: 11,
// //                         color: PdfColors.grey700,
// //                       ),
// //                     ),
// //                     pw.Divider(),
// //                     pw.Text(
// //                       "EDUCATION",
// //                       style: pw.TextStyle(
// //                         fontSize: 12,
// //                         fontWeight: pw.FontWeight.bold,
// //                         color: PdfColors.grey900,
// //                       ),
// //                     ),
// //                     pw.Text(
// //                       "Bellevue College, Seattle, WA\nBachelor of Science in Nursing",
// //                       style: const pw.TextStyle(fontSize: 10),
// //                     ),
// //                     pw.SizedBox(height: 12),
// //                     pw.Text(
// //                       "EXPERIENCE",
// //                       style: pw.TextStyle(
// //                         fontSize: 12,
// //                         fontWeight: pw.FontWeight.bold,
// //                         color: PdfColors.grey900,
// //                       ),
// //                     ),
// //                     pw.Text(
// //                       "Registered Nurse | Providence St. Joseph's | 2018 - Present",
// //                       style: const pw.TextStyle(fontSize: 10),
// //                     ),
// //                     pw.Text(
// //                       "Provide direct patient care, coordinate with interdisciplinary teams, and manage clinical documentation.",
// //                       style: const pw.TextStyle(fontSize: 10),
// //                     ),
// //                     pw.SizedBox(height: 8),
// //                     pw.Text(
// //                       "Registered Nurse | Harborview Medical | 2015 - 2018",
// //                       style: const pw.TextStyle(fontSize: 10),
// //                     ),
// //                     pw.Text(
// //                       "Assisted surgeons and attended to emergency cases, administered medications and provided patient education.",
// //                       style: const pw.TextStyle(fontSize: 10),
// //                     ),
// //                     pw.SizedBox(height: 12),
// //                     pw.Text(
// //                       "REFERENCES",
// //                       style: pw.TextStyle(
// //                         fontSize: 12,
// //                         fontWeight: pw.FontWeight.bold,
// //                         color: PdfColors.grey900,
// //                       ),
// //                     ),
// //                     pw.Text(
// //                       "Available upon request",
// //                       style: const pw.TextStyle(fontSize: 10),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ],
// //       ),
// //     );

// //     return pdf.save();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text('Kristi Laar Resume'),
// //         actions: [
// //           IconButton(
// //             icon: const Icon(Icons.print),
// //             onPressed: () async {
// //               final bytes = await _generatePdfBytes();
// //               await Printing.layoutPdf(onLayout: (_) async => bytes);
// //             },
// //           ),
// //         ],
// //       ),
// //       body: SingleChildScrollView(
// //         child: Row(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             // Sidebar UI
// //             Container(
// //               width: 140,
// //               color: const Color(0xFFEFF4F8),
// //               padding: const EdgeInsets.only(left: 40,top: 20),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   Container(
// //                     width: 84,
// //                     height: 84,
// //                     decoration: BoxDecoration(
// //                       // borderRadius: BorderRadius.circular(6),
// //                       image: DecorationImage(
// //                         image: AssetImage(_photoAsset),
// //                         fit: BoxFit.contain,
// //                       ),
// //                     ),
// //                   ),
// //                   const SizedBox(height: 12),
// //                   const Text(
// //                     "CONTACT",
// //                     style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
// //                   ),
// //                   const Text(
// //                     "311 Elm Avenue\nRiverton, WA 98122\n(555) 123-4567\nkristi.laar@mail.com",
// //                     style: TextStyle(fontSize: 10),
// //                   ),
// //                   const SizedBox(height: 10),
// //                   const Text(
// //                     "COMMUNICATION",
// //                     style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
// //                   ),
// //                   const Text(
// //                     "I have received several awards for outstanding service and patient communication while working in clinical settings.",
// //                     style: TextStyle(fontSize: 10),
// //                   ),
// //                   const SizedBox(height: 10),
// //                   const Text(
// //                     "LEADERSHIP",
// //                     style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
// //                   ),
// //                   const Text(
// //                     "Recognized for outstanding leadership during crisis and day-to-day clinical supervision.",
// //                     style: TextStyle(fontSize: 10),
// //                   ),
// //                 ],
// //               ),
// //             ),

// //             const SizedBox(width: 18),

// //             // Right content
// //             Expanded(
// //               child: Padding(
// //                 padding: const EdgeInsets.all(12),
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: const [
// //                     Text(
// //                       "KRISTI",
// //                       style: TextStyle(
// //                         fontSize: 20,
// //                         fontWeight: FontWeight.bold,
// //                       ),
// //                     ),
// //                     Text(
// //                       "LAAR",
// //                       style: TextStyle(
// //                         fontSize: 20,
// //                         fontWeight: FontWeight.bold,
// //                         letterSpacing: 1.2,
// //                       ),
// //                     ),
// //                     SizedBox(height: 6),
// //                     Text(
// //                       "REGISTERED NURSE",
// //                       style: TextStyle(fontSize: 12, color: Colors.grey),
// //                     ),
// //                     Divider(),
// //                     Text(
// //                       "EDUCATION",
// //                       style: TextStyle(
// //                         fontSize: 13,
// //                         fontWeight: FontWeight.bold,
// //                       ),
// //                     ),
// //                     Text(
// //                       "Bellevue College, Seattle, WA\nBachelor of Science in Nursing",
// //                       style: TextStyle(fontSize: 11),
// //                     ),
// //                     SizedBox(height: 12),
// //                     Text(
// //                       "EXPERIENCE",
// //                       style: TextStyle(
// //                         fontSize: 13,
// //                         fontWeight: FontWeight.bold,
// //                       ),
// //                     ),
// //                     Text(
// //                       "Registered Nurse | Providence St. Joseph's | 2018 - Present",
// //                       style: TextStyle(fontSize: 11),
// //                     ),
// //                     Text(
// //                       "Provide direct patient care, coordinate with interdisciplinary teams, and manage clinical documentation.",
// //                       style: TextStyle(fontSize: 11),
// //                     ),
// //                     SizedBox(height: 8),
// //                     Text(
// //                       "Registered Nurse | Harborview Medical | 2015 - 2018",
// //                       style: TextStyle(fontSize: 11),
// //                     ),
// //                     Text(
// //                       "Assisted surgeons and attended to emergency cases, administered medications and provided patient education.",
// //                       style: TextStyle(fontSize: 11),
// //                     ),
// //                     SizedBox(height: 12),
// //                     Text(
// //                       "REFERENCES",
// //                       style: TextStyle(
// //                         fontSize: 13,
// //                         fontWeight: FontWeight.bold,
// //                       ),
// //                     ),
// //                     Text(
// //                       "Available upon request",
// //                       style: TextStyle(fontSize: 11),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';

class Rf extends StatefulWidget {
  const Rf({super.key});

  @override
  State<Rf> createState() => _RfState();
}

class _RfState extends State<Rf> {
  final String _photoAsset = 'images/rs.png';

  Future<Uint8List> _generatePdfBytes() async {
    final pdf = pw.Document();

    final image = (await rootBundle.load(_photoAsset)).buffer.asUint8List();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(20),
        build: (pw.Context context) => [
          pw.Container(
            decoration: pw.BoxDecoration(
              borderRadius: pw.BorderRadius.circular(10),
              color: PdfColor.fromHex("#D3DAE1"), // ✅ fixed valid hex color
            ),
            padding: const pw.EdgeInsets.all(16),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                // ---------------- Header ----------------
                pw.Row(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Container(
                      width: 80,
                      height: 80,
                      decoration: pw.BoxDecoration(
                        shape: pw.BoxShape.circle,
                        image: pw.DecorationImage(
                          image: pw.MemoryImage(image),
                          fit: pw.BoxFit.cover,
                        ),
                      ),
                    ),
                    pw.SizedBox(width: 16),
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          'ARHAM SARWAR',
                          style: pw.TextStyle(
                            fontSize: 22,
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.black,
                          ),
                        ),
                        pw.Text(
                          'FLUTTER DEVELOPER',
                          style: pw.TextStyle(
                            fontSize: 14,
                            color: PdfColors.grey700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                pw.SizedBox(height: 20),

                // ---------------- Contact Info ----------------
                pw.Text(
                  'CONTACT INFO',
                  style: pw.TextStyle(
                    fontSize: 16,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.black,
                  ),
                ),
                pw.Divider(),
                pw.Text('📞 +92 308 4695012'),
                pw.Text('📧 arhamsarwar786@gmail.com'),
                pw.Text('🌍 Linkedin/arham-sarwar-a1b56b176'),

                pw.SizedBox(height: 20),

                // ---------------- Profile ----------------
                pw.Text(
                  'PROFILE',
                  style: pw.TextStyle(
                    fontSize: 16,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.black,
                  ),
                ),
                pw.Divider(),
                pw.Text(
                  'I am a passionate Flutter developer who loves building cross-platform applications with beautiful UI and smooth performance.',
                ),

                pw.SizedBox(height: 20),

                // ---------------- Skills ----------------
                pw.Text(
                  'SKILLS',
                  style: pw.TextStyle(
                    fontSize: 16,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.black,
                  ),
                ),
                pw.Divider(),
                pw.Bullet(text: 'Flutter & Dart'),
                pw.Bullet(text: 'Firebase Integration'),
                pw.Bullet(text: 'REST API Handling'),
                pw.Bullet(text: 'UI/UX Design'),

                pw.SizedBox(height: 20),

                // ---------------- Education ----------------
                pw.Text(
                  'EDUCATION',
                  style: pw.TextStyle(
                    fontSize: 16,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.black,
                  ),
                ),
                pw.Divider(),
                pw.Text('BS Computer Science - Virtual University of Pakistan'),
              ],
            ),
          ),
        ],
      ),
    );

    return pdf.save();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CV Template 2'),
        actions: [
          IconButton(
            icon: const Icon(Icons.print),
            onPressed: () async {
              try {
                final bytes = await _generatePdfBytes();
                await Printing.layoutPdf(onLayout: (_) async => bytes);
              } catch (e) {
                debugPrint('PDF generation error: $e');
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text('Error: $e')));
              }
            },
          ),
        ],
      ),
      body: const Center(
        child: Text(
          'Preview Your CV Design Here (PDF will match this layout)',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:pdf/widgets.dart' as pw;
// import 'package:pdf/pdf.dart';
// import 'package:printing/printing.dart';

// class Cv2Screen extends StatefulWidget {
//   const Cv2Screen({super.key});

//   @override
//   State<Cv2Screen> createState() => _Cv2ScreenState();
// }

// class _Cv2ScreenState extends State<Cv2Screen> {
final String _photoAsset = 'assets/images/b.png';

Future<Uint8List> _generatePdfBytes() async {
  final pdf = pw.Document();

  final image = (await rootBundle.load(_photoAsset)).buffer.asUint8List();

  pdf.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(20),
      build: (pw.Context context) => [
        pw.Container(
          decoration: pw.BoxDecoration(
            borderRadius: pw.BorderRadius.circular(10),
            color: PdfColor.fromHex("#D3DAE1"), // ✅ fixed valid hex color
          ),
          padding: const pw.EdgeInsets.all(16),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // ---------------- Header ----------------
              pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Container(
                    width: 80,
                    height: 80,
                    decoration: pw.BoxDecoration(
                      shape: pw.BoxShape.circle,
                      image: pw.DecorationImage(
                        image: pw.MemoryImage(image),
                        fit: pw.BoxFit.cover,
                      ),
                    ),
                  ),
                  pw.SizedBox(width: 16),
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        'ARHAM SARWAR',
                        style: pw.TextStyle(
                          fontSize: 22,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.black,
                        ),
                      ),
                      pw.Text(
                        'FLUTTER DEVELOPER',
                        style: pw.TextStyle(
                          fontSize: 14,
                          color: PdfColors.grey700,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              pw.SizedBox(height: 20),

              // ---------------- Contact Info ----------------
              pw.Text(
                'CONTACT INFO',
                style: pw.TextStyle(
                  fontSize: 16,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.black,
                ),
              ),
              pw.Divider(),
              pw.Text('📞 +92 308 4695012'),
              pw.Text('📧 arhamsarwar786@gmail.com'),
              pw.Text('🌍 Linkedin/arham-sarwar-a1b56b176'),

              pw.SizedBox(height: 20),

              // ---------------- Profile ----------------
              pw.Text(
                'PROFILE',
                style: pw.TextStyle(
                  fontSize: 16,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.black,
                ),
              ),
              pw.Divider(),
              pw.Text(
                'I am a passionate Flutter developer who loves building cross-platform applications with beautiful UI and smooth performance.',
              ),

              pw.SizedBox(height: 20),

              // ---------------- Skills ----------------
              pw.Text(
                'SKILLS',
                style: pw.TextStyle(
                  fontSize: 16,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.black,
                ),
              ),
              pw.Divider(),
              pw.Bullet(text: 'Flutter & Dart'),
              pw.Bullet(text: 'Firebase Integration'),
              pw.Bullet(text: 'REST API Handling'),
              pw.Bullet(text: 'UI/UX Design'),

              pw.SizedBox(height: 20),

              // ---------------- Education ----------------
              pw.Text(
                'EDUCATION',
                style: pw.TextStyle(
                  fontSize: 16,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.black,
                ),
              ),
              pw.Divider(),
              pw.Text('BS Computer Science - Virtual University of Pakistan'),
            ],
          ),
        ),
      ],
    ),
  );

  return pdf.save();
}

@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: const Text('CV Template 2'),
      actions: [
        IconButton(
          icon: const Icon(Icons.print),
          onPressed: () async {
            try {
              final bytes = await _generatePdfBytes();
              await Printing.layoutPdf(onLayout: (_) async => bytes);
            } catch (e) {
              debugPrint('PDF generation error: $e');
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('Error: $e')));
            }
          },
        ),
      ],
    ),
    body: const Center(
      child: Text(
        'Preview Your CV Design Here (PDF will match this layout)',
        textAlign: TextAlign.center,
      ),
    ),
  );
}

// }
