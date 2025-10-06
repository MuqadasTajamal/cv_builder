import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class Pdf7Screen extends StatelessWidget {
  const Pdf7Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Resume"),
        actions: [
          IconButton(
            icon: const Icon(Icons.print),
            onPressed: () async {
              await Printing.layoutPdf(
                onLayout: (format) async => await _buildPdf(format),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: _buildResumeUI(),
      ),
    );
  }

  /// ---------- FLUTTER UI ----------
  Widget _buildResumeUI() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Header
        Row(
          children: [
            Container(
              child: Image.asset(
                "images/1.jpg",
                width: 90,
                height: 90,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "ISHAAN AGARWAL",
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "New Delhi, India 110034",
                    style: TextStyle(fontSize: 12),
                  ),
                  Text("+91 22 5555 3345", style: TextStyle(fontSize: 12)),
                  Text("i.agarwal@sample.in", style: TextStyle(fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
        // const SizedBox(height: 12),
        const SizedBox(height: 20),

        /// Sections
        _section(
          "About",
          "Experienced software engineer with over 5+ years of expertise in mobile and backend development. Proven ability to excel in tackling challenging problems efficiently. Beginning my career in mobile app development and transitioning into backend technologies, I am dedicated to continuous learning and eager to contribute to innovative projects. Expertise includes CICD deployment and a passion for exploring cutting-edge technologies, particularly in the realm of AI. Ready to bring technical excellence to any dynamic and exciting venture.",
        ),

        _section(
          "CORE QUALIFICATIONS",
          "• Cash register operation\n• POS system operation\n• Sales expertise\n• Teamwork\n• Inventory management\n• Accurate money handling\n• Documentation & record-keeping\n• Retail merchandising expertise",
        ),

        _section(
          "EXPERIENCE",
          "Full Stack Developer (Flutter + Backend + Deployments) [Promoted]\nSecureHops | www.securehops.com\nSept 2023 – Current",
          //\nTeam Lead (Flutter + Backend) [Promoted]\nSecureHops | www.securehops.com\nJan 2023 – Current\nFlutter Developer\nSecureHops | www.securehops.com\nJuly 2022 – Current\nFlutter Developer\nSalamgram Inc | www.salamgram.com"
          //     "RETAIL SALES ASSOCIATE, 02/2021 - Current\nZARA, New Delhi, India\n• Increased monthly sales 10% by effectively upselling and cross-selling products.\n• Prevented store losses by leveraging awareness and attention to detail.\n• Processed sales transactions and maintained accurate drawers.\n\n"
          //     "BARISTA, 05/2021 - 02/2021\nDunkin, Donuts, New Delhi, India\n• Upsold seasonal menu items, boosting average store sales by ₹1500 weekly.\n• Educated coworkers on specialty drinks preparation and inspired confidence.\n• Educated customers on fair-trade and sustainable coffee purchasing benefits.\n\n"
          //     "CASHIER, 07/2017 _ 02/2019\nBurger King, New Delhi, India\n• Answered customer questions accurately and promptly.\n• Maintained current knowledge of store offerings and promotions.\n• Monitored self-checkout systems and provided assistance.",
        ),
        _section(
          "title",
          "\nSecureHops | www.securehops.com\nSept 2023 – Current",
        ),

        _section(
          "EDUCATION",
          "Oxford Software Institute & Oxford School of English, New Delhi, India, 2018\nFinancial Accounting",
        ),
      ],
    );
  }

  Widget _section(String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 2.5,
            width: 150,
            color: const Color.fromARGB(255, 150, 13, 4),
          ),
          Container(height: 2.5, color: const Color.fromARGB(255, 150, 13, 4)),
          Container(
            height: 2.5,
            width: 150,
            color: const Color.fromARGB(255, 150, 13, 4),
          ), // 🔴 Bold red line above heading
          const SizedBox(height: 6),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 150,
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(255, 150, 13, 4),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(child: Text(content)),
            ],
          ),
        ],
      ),
    );
  }

  /// ---------- PDF BUILDER ----------
  Future<Uint8List> _buildPdf(PdfPageFormat format) async {
    final pdf = pw.Document();

    final profileImage = pw.MemoryImage(
      (await rootBundle.load('images/1.jpg')).buffer.asUint8List(),
    );
    pdf.addPage(
      pw.MultiPage(
        // pageFormat: format,
        theme: pw.ThemeData.withFont(
          base: pw.Font.ttf(await rootBundle.load("fonts/Roboto.ttf")),
          bold: pw.Font.ttf(await rootBundle.load("fonts/Roboto.ttf")),
        ),
        margin: const pw.EdgeInsets.only(left: 10, bottom: 20, top: 10),
        build: (context) => [
          /// Header
          pw.Container(
            height: 60,
            color: PdfColor.fromHex("#A2383F"),
            width: double.infinity,
          ), // 🔴 Single red line
          pw.SizedBox(height: 20),
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.SizedBox(width: 30), // ✅ FIXED (was height: 30)
              pw.Container(
                height: 130,
                width: 130,
                color: PdfColors.amber,
                child: pw.Center(
                  child: pw.Image(profileImage, fit: pw.BoxFit.cover),
                ),
              ),
              pw.SizedBox(width: 20),
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    "ISHAAN AGARWAL",
                    style: pw.TextStyle(
                      fontSize: 26,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  pw.SizedBox(height: 10),
                  pw.Row(children: [pw.Text(" New Delhi, India 110034")]),
                  pw.SizedBox(height: 5),
                  pw.Row(children: [pw.Text("+91 22 5555 3345")]),
                  pw.SizedBox(height: 5),
                  pw.Row(children: [pw.Text("i.agarwal@sample.in")]),
                ],
              ),
            ],
          ),
          pw.SizedBox(height: 12),
          pw.SizedBox(height: 20),

          /// Sections
          _pdfSection(
            "PROFESSIONAL SUMMARY",
            "Customer-focused Retail Sales professional with in-depth understanding of retail dynamics, marketing and customer service. Offering 5 years of experience providing quality product recommendations and solutions to meet customer expectations and needs. Demonstrated record of exceeding revenue targets by leveraging sales expertise and communication skills.",
            "",
          ),

          _pdfSection(
            "CORE QUALIFICATIONS",
            ". Cash register operation                        . POS system operation\n. Sales expertise                                    . Teamwork\n. Inventory management                        . Accurate money handling\n. Documentation & record-keeping         . Retail merchandising expertise",
            "",
          ),

          _pdfSection(
            "About",
            "Experienced software engineer with over 5+ years of expertise in mobile and backend development. Proven ability to excel in tackling challenging problems efficiently. Beginning my career in mobile app development and transitioning into backend technologies, I am dedicated to continuous learning and eager to contribute to innovative projects. Expertise includes CICD deployment and a passion for exploring cutting-edge technologies, particularly in the realm of AI. Ready to bring technical excellence to any dynamic and exciting venture.",
            "",
          ),

          _pdfSection(
            "EDUCATION",
            "Oxford Software Institute & Oxford School of English, New Delhi, India, 2018\nFinancial Accounting\nBachelor of Science in Computer Science, XYZ University _ 2022Intermediate in Pre-Engineering, ABC College _ 2018Matriculation in Science, Govt. High School _ 2016",
            "",
          ),
        ],
      ),
    );

    // pdf.addPage(
    //   pw.MultiPage(
    //     // pageFormat: format,
    //     margin: const pw.EdgeInsets.only(left: 10, bottom: 20, top: 10),
    //     build: (context) => [
    //       /// Header
    //       pw.Container(
    //         height: 60,
    //         color: PdfColor.fromHex("#A2383F"),
    //         width: double.infinity,
    //       ), // 🔴 Single red line
    //       pw.SizedBox(height: 20),
    //       pw.Row(
    //         crossAxisAlignment: pw.CrossAxisAlignment.start,
    //         children: [
    //           pw.SizedBox(height: 30),
    //           pw.Container(
    //             height: 130,
    //             width: 130,
    //             color: PdfColors.amber,
    //             child: pw.Center(
    //               child: pw.Image(profileImage, fit: pw.BoxFit.cover),
    //             ),
    //           ),
    //           pw.SizedBox(width: 20),
    //           pw.Column(
    //             crossAxisAlignment: pw.CrossAxisAlignment.start,
    //             children: [
    //               pw.Text(
    //                 "ISHAAN AGARWAL",
    //                 style: pw.TextStyle(
    //                   fontSize: 26,
    //                   fontWeight: pw.FontWeight.bold,
    //                 ),
    //               ),
    //               pw.SizedBox(height: 10),
    //               pw.Row(children: [pw.Text(" New Delhi, India 110034")]),
    //               pw.SizedBox(height: 5),

    //               pw.Row(children: [pw.Text("+91 22 5555 3345")]),
    //               pw.SizedBox(height: 5),

    //               pw.Row(children: [pw.Text("i.agarwal@sample.in")]),
    //             ],
    //           ),
    //         ],
    //       ),
    //       pw.SizedBox(height: 12),
    //       // pw.Container(height: 3, color: PdfColors.red), // 🔴 Single red line
    //       pw.SizedBox(height: 20),

    //       /// Sections
    //       _pdfSection(
    //         "PROFESSIONAL SUMMARY",
    //         "Customer-focused Retail Sales professional with in-depth understanding of retail dynamics, marketing and customer service. Offering 5 years of experience providing quality product recommendations and solutions to meet customer expectations and needs. Demonstrated record of exceeding revenue targets by leveraging sales expertise and communication skills.",
    //         "",
    //       ),

    //       _pdfSection(
    //         "CORE QUALIFICATIONS",
    //         ". Cash register operation                        . POS system operation\n. Sales expertise                                    . Teamwork\n. Inventory management                        . Accurate money handling\n. Documentation & record-keeping         . Retail merchandising expertise",
    //         "",
    //       ),

    //       _pdfSection(
    //         "About",
    //         "Experienced software engineer with over 5+ years of expertise in mobile and backend development. Proven ability to excel in tackling challenging problems efficiently. Beginning my career in mobile app development and transitioning into backend technologies, I am dedicated to continuous learning and eager to contribute to innovative projects. Expertise includes CICD deployment and a passion for exploring cutting-edge technologies, particularly in the realm of AI. Ready to bring technical excellence to any dynamic and exciting venture.",
    //         "",
    //         // "EXPERIENCE",
    //         //  "Full Stack Developer (Flutter + Backend + Deployments) [Promoted]\nSecureHops | www.securehops.com\nSept 2023 – Current"
    //         // "RETAIL SALES ASSOCIATE, 02/2021 - Current\nZARA, New Delhi, India\n. Increased monthly sales 10% by effectively upselling and cross-selling products.\n. Prevented store losses by leveraging awareness and attention to detail.\n. Processed sales transactions and maintained accurate drawers.\n\n"
    //         //     "BARISTA, 05/2021 - 02/2021\nDunkin, Donuts, New Delhi, India\n. Upsold seasonal menu items, boosting average store sales by 1500 weekly.\n. Educated coworkers on specialty drinks preparation and inspired confidence.\n. Educated customers on fair-trade and sustainable coffee purchasing benefits.\n\n"
    //         //     "CASHIER, 07/2017 _ 02/2019\nBurger King, New Delhi, India\n. Answered customer questions accurately and promptly.\n. Maintained current knowledge of store offerings and promotions.\n. Monitored self-checkout systems and provided assistance.\n. Monitored self-checkout systems and provided assistance.\n. Monitored self-checkout systems and provided assistance.",
    //       ),
    //       // pw.SizedBox(height: 20),
    //       _pdfSection(
    //         "EDUCATION",
    //         "Oxford Software Institute & Oxford School of English, New Delhi, India, 2018\nFinancial Accounting\nBachelor of Science in Computer Science, XYZ University _ 2022Intermediate in Pre-Engineering, ABC College _ 2018Matriculation in Science, Govt. High School _ 2016",
    //         "",
    //       ),
    //     ],
    //   ),
    // );

    return pdf.save();
  }

  pw.Widget _pdfSection(String title, String content, String subtext) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 30.0, top: 4),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          // pw.SizedBox(height: 20),
          pw.Container(
            height: 2.5,
            width: 150,
            color: PdfColor.fromHex("#A2383F"),
          ),
          pw.Stack(
            children: [
              pw.Container(
                height: 2.5,
                width: 150,
                color: PdfColor.fromHex("#A2383F"),
              ),
              pw.Container(height: 2.5, color: PdfColor.fromHex("#8E4857")),
            ],
          ),
          // 🔴 Bold red line
          pw.Container(
            height: 2.5,
            width: 150,
            color: PdfColor.fromHex("#A2383F"),
          ),
          pw.SizedBox(height: 6),
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.SizedBox(
                width: 150,
                child: pw.Text(
                  title,
                  style: pw.TextStyle(
                    fontSize: 16,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.black,
                  ),
                ),
              ),
              pw.SizedBox(width: 16),
              pw.Column(
                children: [
                  pw.Expanded(
                    child: pw.Text(
                      content,
                      style: pw.TextStyle(
                        fontSize: 15,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                  ),

                  pw.Expanded(
                    child: pw.Text(subtext, style: pw.TextStyle(fontSize: 12)),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
