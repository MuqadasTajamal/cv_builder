// // import 'dart:typed_data';
// // import 'package:flutter/material.dart';
// // import 'package:flutter/services.dart' show rootBundle;
// // import 'package:pdf/pdf.dart';
// // import 'package:pdf/widgets.dart' as pw;
// // import 'package:printing/printing.dart';

// // class CvScreen extends StatefulWidget {
// //   const CvScreen({super.key});

// //   @override
// //   State<CvScreen> createState() => _CvScreenState();
// // }

// // class _CvScreenState extends State<CvScreen> {
// //   final String _photoAsset = 'images/rs.png';

// //   Future<Uint8List> _generatePdfBytes() async {
// //     final pdf = pw.Document();
// //     final image = (await rootBundle.load(_photoAsset)).buffer.asUint8List();

// //     pdf.addPage(
// //       pw.Page(
// //         pageFormat: PdfPageFormat.a4,
// //         build: (pw.Context context) {
// //           return pw.Row(
// //             crossAxisAlignment: pw.CrossAxisAlignment.start,
// //             children: [
// //               // ---------------- LEFT PANEL ----------------
// //               pw.Container(
// //                 width: 150,
// //                 color: PdfColor.fromHex("#E6EBF2"),
// //                 padding: const pw.EdgeInsets.all(16),
// //                 child: pw.Column(
// //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
// //                   children: [
// //                     pw.Center(
// //                       child: pw.Container(
// //                         width: 80,
// //                         height: 80,
// //                         decoration: pw.BoxDecoration(
// //                           shape: pw.BoxShape.circle,
// //                           image: pw.DecorationImage(
// //                             image: pw.MemoryImage(image),
// //                             fit: pw.BoxFit.cover,
// //                           ),
// //                         ),
// //                       ),
// //                     ),
// //                     pw.SizedBox(height: 20),

// //                     // CONTACT
// //                     pw.Text(
// //                       'CONTACT',
// //                       style: pw.TextStyle(
// //                         fontSize: 12,
// //                         fontWeight: pw.FontWeight.bold,
// //                         color: PdfColors.black,
// //                       ),
// //                     ),
// //                     pw.SizedBox(height: 4),
// //                     pw.Text('123 Street'),
// //                     pw.Text('Lahore, Pakistan'),
// //                     pw.Text('+92 308 4695012'),
// //                     pw.Text('muqadas@gmail.com'),

// //                     pw.SizedBox(height: 20),

// //                     // COMMUNICATION
// //                     pw.Text(
// //                       'COMMUNICATION',
// //                       style: pw.TextStyle(
// //                         fontSize: 12,
// //                         fontWeight: pw.FontWeight.bold,
// //                         color: PdfColors.black,
// //                       ),
// //                     ),
// //                     pw.SizedBox(height: 4),
// //                     pw.Text(
// //                       'Strong communication and teamwork skills with experience in collaborative projects.',
// //                     ),

// //                     pw.SizedBox(height: 20),

// //                     // LEADERSHIP
// //                     pw.Text(
// //                       'LEADERSHIP',
// //                       style: pw.TextStyle(
// //                         fontSize: 12,
// //                         fontWeight: pw.FontWeight.bold,
// //                         color: PdfColors.black,
// //                       ),
// //                     ),
// //                     pw.SizedBox(height: 4),
// //                     pw.Text(
// //                       'Recognized for initiative and responsibility in managing development tasks.',
// //                     ),
// //                   ],
// //                 ),
// //               ),

// //               // ---------------- RIGHT PANEL ----------------
// //               pw.Expanded(
// //                 child: pw.Container(
// //                   color: PdfColors.white,
// //                   padding: const pw.EdgeInsets.only(
// //                     left: 24,
// //                     top: 24,
// //                     right: 16,
// //                   ),
// //                   child: pw.Column(
// //                     crossAxisAlignment: pw.CrossAxisAlignment.start,
// //                     children: [
// //                       // Header
// //                       pw.Text(
// //                         'MUQADAS',
// //                         style: pw.TextStyle(
// //                           fontSize: 24,
// //                           fontWeight: pw.FontWeight.bold,
// //                           color: PdfColors.black,
// //                         ),
// //                       ),
// //                       pw.Text(
// //                         'FLUTTER DEVELOPER',
// //                         style: pw.TextStyle(
// //                           fontSize: 14,
// //                           color: PdfColors.grey700,
// //                         ),
// //                       ),
// //                       pw.SizedBox(height: 20),

// //                       // EDUCATION
// //                       pw.Text(
// //                         'EDUCATION',
// //                         style: pw.TextStyle(
// //                           fontSize: 14,
// //                           fontWeight: pw.FontWeight.bold,
// //                           color: PdfColors.black,
// //                         ),
// //                       ),
// //                       pw.Divider(),
// //                       pw.Text(
// //                         'BS Computer Science - Virtual University of Pakistan',
// //                       ),
// //                       pw.Text('Graduation: 2024'),

// //                       pw.SizedBox(height: 20),

// //                       // EXPERIENCE
// //                       pw.Text(
// //                         'EXPERIENCE',
// //                         style: pw.TextStyle(
// //                           fontSize: 14,
// //                           fontWeight: pw.FontWeight.bold,
// //                           color: PdfColors.black,
// //                         ),
// //                       ),
// //                       pw.Divider(),
// //                       pw.Text(
// //                         'Flutter Developer | 2023 - Present',
// //                         style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
// //                       ),
// //                       pw.Text(
// //                         'Developed cross-platform mobile applications using Flutter with modern UI/UX design.',
// //                       ),
// //                       pw.SizedBox(height: 8),
// //                       pw.Text(
// //                         'Intern | 2022 - 2023',
// //                         style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
// //                       ),
// //                       pw.Text(
// //                         'Assisted in API integration and Firebase setup for Android and iOS projects.',
// //                       ),

// //                       pw.SizedBox(height: 20),

// //                       // REFERENCES
// //                       pw.Text(
// //                         'REFERENCES',
// //                         style: pw.TextStyle(
// //                           fontSize: 14,
// //                           fontWeight: pw.FontWeight.bold,
// //                           color: PdfColors.black,
// //                         ),
// //                       ),
// //                       pw.Divider(),
// //                       pw.Text('Available upon request'),
// //                     ],
// //                   ),
// //                 ),
// //               ),
// //             ],
// //           );
// //         },
// //       ),
// //     );

// //     return pdf.save();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text('Resume - Muqadas'),
// //         actions: [
// //           IconButton(
// //             icon: const Icon(Icons.picture_as_pdf),
// //             onPressed: () async {
// //               try {
// //                 final bytes = await _generatePdfBytes();
// //                 await Printing.layoutPdf(onLayout: (_) async => bytes);
// //               } catch (e) {
// //                 debugPrint('PDF generation error: $e');
// //                 ScaffoldMessenger.of(
// //                   context,
// //                 ).showSnackBar(SnackBar(content: Text('Error: $e')));
// //               }
// //             },
// //           ),
// //         ],
// //       ),
// //       body: const Center(
// //         child: Text(
// //           'Your resume will be generated in the Kristi Laar style ✨',
// //           textAlign: TextAlign.center,
// //         ),
// //       ),
// //     );
// //   }
// // }

// import 'dart:typed_data';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart' show rootBundle;
// import 'package:pdf/pdf.dart';
// import 'package:pdf/widgets.dart' as pw;
// import 'package:printing/printing.dart';

// class Cv3Screen extends StatefulWidget {
//   const Cv3Screen({super.key});

//   @override
//   State<Cv3Screen> createState() => _Cv3ScreenState();
// }

// class _Cv3ScreenState extends State<Cv3Screen> {
//   final String _photoAsset = 'images/rs.png';

//   // Generate PDF with multipage + repeating left column
//   Future<Uint8List> _generatePdfBytes() async {
//     final pdf = pw.Document();
//     final imageBytes = (await rootBundle.load(
//       _photoAsset,
//     )).buffer.asUint8List();

//     pdf.addPage(
//       pw.MultiPage(
//         pageFormat: PdfPageFormat.a4,
//         margin: const pw.EdgeInsets.all(0),
//         build: (pw.Context context) {
//           return [
//             pw.Row(
//               crossAxisAlignment: pw.CrossAxisAlignment.start,
//               children: [
//                 // LEFT SIDEBAR (Repeats on every page)
//                 pw.Container(
//                   width: 150,
//                   color: PdfColor.fromHex("#E6EBF2"),
//                   padding: const pw.EdgeInsets.all(14),
//                   child: pw.Column(
//                     crossAxisAlignment: pw.CrossAxisAlignment.start,
//                     children: [
//                       pw.Center(
//                         child: pw.Container(
//                           width: 80,
//                           height: 80,
//                           decoration: pw.BoxDecoration(
//                             shape: pw.BoxShape.circle,
//                             image: pw.DecorationImage(
//                               image: pw.MemoryImage(imageBytes),
//                               fit: pw.BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       pw.SizedBox(height: 18),
//                       pw.Text(
//                         'CONTACT',
//                         style: pw.TextStyle(
//                           fontSize: 12,
//                           fontWeight: pw.FontWeight.bold,
//                         ),
//                       ),
//                       pw.SizedBox(height: 6),
//                       pw.Text('123 Street'),
//                       pw.Text('Lahore, Pakistan'),
//                       pw.Text('+92 308 4695012'),
//                       pw.Text('muqadas@gmail.com'),
//                       pw.SizedBox(height: 14),
//                       pw.Text(
//                         'COMMUNICATION',
//                         style: pw.TextStyle(
//                           fontSize: 12,
//                           fontWeight: pw.FontWeight.bold,
//                         ),
//                       ),
//                       pw.SizedBox(height: 6),
//                       pw.Text('Strong communication and teamwork skills.'),
//                       pw.SizedBox(height: 14),
//                       pw.Text(
//                         'LEADERSHIP',
//                         style: pw.TextStyle(
//                           fontSize: 12,
//                           fontWeight: pw.FontWeight.bold,
//                         ),
//                       ),
//                       pw.SizedBox(height: 6),
//                       pw.Text('Recognized for initiative and responsibility.'),
//                     ],
//                   ),
//                 ),

//                 // RIGHT SIDE (Auto Multi-page Content)
//                 pw.Expanded(
//                   child: pw.Container(
//                     color: PdfColors.white,
//                     padding: const pw.EdgeInsets.only(
//                       left: 22,
//                       top: 18,
//                       right: 18,
//                       bottom: 20,
//                     ),
//                     child: pw.Column(
//                       crossAxisAlignment: pw.CrossAxisAlignment.start,
//                       children: [
//                         pw.Text(
//                           'MUQADAS',
//                           style: pw.TextStyle(
//                             fontSize: 24,
//                             fontWeight: pw.FontWeight.bold,
//                           ),
//                         ),
//                         pw.Text(
//                           'FLUTTER DEVELOPER',
//                           style: pw.TextStyle(
//                             fontSize: 14,
//                             color: PdfColors.grey700,
//                           ),
//                         ),
//                         pw.SizedBox(height: 14),
//                         pw.Text(
//                           'EDUCATION',
//                           style: pw.TextStyle(
//                             fontSize: 14,
//                             fontWeight: pw.FontWeight.bold,
//                           ),
//                         ),
//                         pw.Divider(),
//                         pw.Text(
//                           'BS Computer Science - Virtual University of Pakistan (2020 - 2024)',
//                         ),
//                         pw.SizedBox(height: 12),

//                         pw.Text(
//                           'EXPERIENCE',
//                           style: pw.TextStyle(
//                             fontSize: 14,
//                             fontWeight: pw.FontWeight.bold,
//                           ),
//                         ),
//                         pw.Divider(),
//                         // Long repeating content to show multipage
//                         ...List.generate(
//                           20,
//                           (i) => pw.Padding(
//                             padding: const pw.EdgeInsets.only(bottom: 6),
//                             child: pw.Column(
//                               crossAxisAlignment: pw.CrossAxisAlignment.start,
//                               children: [
//                                 pw.Text(
//                                   'Flutter Developer | 2023 - Present',
//                                   style: pw.TextStyle(
//                                     fontWeight: pw.FontWeight.bold,
//                                   ),
//                                 ),
//                                 pw.Text(
//                                   'Built cross-platform apps with Flutter, integrated REST APIs and Firebase. (Item ${i + 1})',
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),

//                         pw.SizedBox(height: 14),
//                         pw.Text(
//                           'REFERENCES',
//                           style: pw.TextStyle(
//                             fontSize: 14,
//                             fontWeight: pw.FontWeight.bold,
//                           ),
//                         ),
//                         pw.Divider(),
//                         pw.Text('Available upon request'),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ];
//         },
//       ),
//     );

//     return pdf.save();
//   }

//   // UI Layout for Chrome Preview
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Resume - Muqadas (MultiPage)'),
//         actions: [
//           IconButton(
//             tooltip: 'Generate PDF / Print',
//             icon: const Icon(Icons.picture_as_pdf),
//             onPressed: () async {
//               try {
//                 final bytes = await _generatePdfBytes();
//                 await Printing.layoutPdf(onLayout: (_) async => bytes);
//               } catch (e) {
//                 debugPrint('PDF generation error: $e');
//                 if (mounted) {
//                   ScaffoldMessenger.of(
//                     context,
//                   ).showSnackBar(SnackBar(content: Text('Error: $e')));
//                 }
//               }
//             },
//           ),
//         ],
//       ),
//       body: const Center(
//         child: Padding(
//           padding: EdgeInsets.all(16.0),
//           child: Text(
//             'Click the PDF icon in the AppBar to preview or print your multi-page resume.\n'
//             'If you add more experience items, new pages will be created automatically!',
//             textAlign: TextAlign.center,
//           ),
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

class Cv3Screen extends StatefulWidget {
  const Cv3Screen({super.key});

  @override
  State<Cv3Screen> createState() => _Cv3ScreenState();
}

class _Cv3ScreenState extends State<Cv3Screen> {
  final String _photoAsset = 'assets/rs.png';

  Future<Uint8List> _generatePdfBytes() async {
    final pdf = pw.Document();
    final image = (await rootBundle.load(_photoAsset)).buffer.asUint8List();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(0),
        // ✅ Sidebar as repeating header
        header: (context) => pw.Container(
          color: PdfColor.fromHex("#E6EBF2"),
          height: 100,
          padding: const pw.EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: pw.Row(
            children: [
              pw.Container(
                width: 60,
                height: 60,
                decoration: pw.BoxDecoration(
                  shape: pw.BoxShape.circle,
                  image: pw.DecorationImage(
                    image: pw.MemoryImage(image),
                    fit: pw.BoxFit.cover,
                  ),
                ),
              ),
              pw.SizedBox(width: 20),
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                mainAxisAlignment: pw.MainAxisAlignment.center,
                children: [
                  pw.Text(
                    'MUQADAS',
                    style: pw.TextStyle(
                      fontSize: 20,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  pw.Text(
                    'FLUTTER DEVELOPER',
                    style: pw.TextStyle(fontSize: 12, color: PdfColors.grey700),
                  ),
                ],
              ),
            ],
          ),
        ),

        build: (context) => [
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // LEFT SIDEBAR
              pw.Container(
                width: 150,
                color: PdfColor.fromHex("#E6EBF2"),
                padding: const pw.EdgeInsets.all(14),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      'CONTACT',
                      style: pw.TextStyle(
                        fontSize: 12,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.SizedBox(height: 6),
                    pw.Text('Lahore, Pakistan'),
                    pw.Text('+92 308 4695012'),
                    pw.Text('muqadas@gmail.com'),
                    pw.SizedBox(height: 12),
                    pw.Text(
                      'SKILLS',
                      style: pw.TextStyle(
                        fontSize: 12,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.SizedBox(height: 6),
                    pw.Text('Flutter, Dart, Firebase, REST API, UI/UX'),
                  ],
                ),
              ),

              // RIGHT MAIN CONTENT (auto multipage)
              pw.Expanded(
                child: pw.Container(
                  color: PdfColors.white,
                  padding: const pw.EdgeInsets.all(20),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        'PROFILE',
                        style: pw.TextStyle(
                          fontSize: 14,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      pw.Divider(),
                      pw.Text(
                        'I am a passionate Flutter developer who loves building beautiful and performant cross-platform apps.',
                      ),

                      pw.SizedBox(height: 14),
                      pw.Text(
                        'EDUCATION',
                        style: pw.TextStyle(
                          fontSize: 14,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      pw.Divider(),
                      pw.Text(
                        'BS Computer Science - Virtual University of Pakistan (2020 - 2024)',
                      ),

                      pw.SizedBox(height: 14),
                      pw.Text(
                        'EXPERIENCE',
                        style: pw.TextStyle(
                          fontSize: 14,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      pw.Divider(),

                      // Long list to show multipage
                      ...List.generate(
                        30,
                        (index) => pw.Padding(
                          padding: const pw.EdgeInsets.only(bottom: 8),
                          child: pw.Text(
                            'Flutter Developer at XYZ Company (Item ${index + 1}) - Developed full-stack mobile apps with Firebase integration.',
                          ),
                        ),
                      ),

                      pw.SizedBox(height: 20),
                      pw.Text(
                        'REFERENCES',
                        style: pw.TextStyle(
                          fontSize: 14,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      pw.Divider(),
                      pw.Text('Available upon request.'),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CV Template - Muqadas'),
        actions: [
          IconButton(
            icon: const Icon(Icons.picture_as_pdf),
            onPressed: () async {
              try {
                final bytes = await _generatePdfBytes();
                await Printing.layoutPdf(onLayout: (_) async => bytes);
              } catch (e) {
                debugPrint('PDF generation error: $e');
                if (mounted) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text('Error: $e')));
                }
              }
            },
          ),
        ],
      ),
      body: const Center(
        child: Text(
          'Click the PDF icon to generate your CV.\nMulti-page layout now works perfectly!',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
