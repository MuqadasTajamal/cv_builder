import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class secondScreen extends StatelessWidget {
  const secondScreen({super.key});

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
          "PROFESSIONAL SUMMARY",
          "Customer-focused Retail Sales professional with in-depth understanding of retail dynamics, marketing and customer service. Offering 5 years of experience providing quality product recommendations and solutions to meet customer expectations and needs. Demonstrated record of exceeding revenue targets by leveraging sales expertise and communication skills.",
        ),

        _section(
          "CORE QUALIFICATIONS",
          "• Cash register operation\n• POS system operation\n• Sales expertise\n• Teamwork\n• Inventory management\n• Accurate money handling\n• Documentation & record-keeping\n• Retail merchandising expertise",
        ),

        _section(
          "EXPERIENCE",
          "RETAIL SALES ASSOCIATE, 02/2021 - Current\nZARA, New Delhi, India\n• Increased monthly sales 10% by effectively upselling and cross-selling products.\n• Prevented store losses by leveraging awareness and attention to detail.\n• Processed sales transactions and maintained accurate drawers.\n\n"
              "BARISTA, 05/2021 - 02/2021\nDunkin, Donuts, New Delhi, India\n• Upsold seasonal menu items, boosting average store sales by ₹1500 weekly.\n• Educated coworkers on specialty drinks preparation and inspired confidence.\n• Educated customers on fair-trade and sustainable coffee purchasing benefits.\n\n"
              "CASHIER, 07/2017 _ 02/2019\nBurger King, New Delhi, India\n• Answered customer questions accurately and promptly.\n• Maintained current knowledge of store offerings and promotions.\n• Monitored self-checkout systems and provided assistance.",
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
              pw.SizedBox(height: 30),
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
                    "Arham Sarwer",
                    style: pw.TextStyle(
                      fontSize: 26,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  pw.Text(
                    "Senior Flutter Developer (Backend + AI + Deployment)",
                    style: pw.TextStyle(
                      // fontSize: 2,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  pw.SizedBox(height: 10),
                  pw.Row(children: [pw.Text("+92 308 4695012")]),
                  pw.SizedBox(height: 5),

                  pw.Row(children: [pw.Text("arhamsarwer786@gmail.com")]),
                  pw.SizedBox(height: 5),

                  pw.Row(
                    children: [pw.Text("Linkedin/arham-sarwar-a1b56b176")],
                  ),
                ],
              ),
            ],
          ),
          pw.SizedBox(height: 12),
          // pw.Container(height: 3, color: PdfColors.red), // 🔴 Single red line
          pw.SizedBox(height: 20),

          /// Sections
          _pdfSection(
            "PROFESSIONAL SUMMARY",
            "Senior Flutter Developer with 6+ years of experience in mobile app development, backend integration, and clouddeployment. Skilled in Flutter, Firebase, CI/CD, and DevOps, with expertise in backend systems and Al solutions.Passionate about building scalable, high-quality applications that drive innovation.",
          ),

          _pdfSection(
            "CORE QUALIFICATIONS",
            ". Cash register operation                        . POS system operation\n. Sales expertise                                    . Teamwork\n. Inventory management                        . Accurate money handling\n. Documentation & record-keeping         . Retail merchandising expertise",
          ),

          _pdfSection(
            "EXPERIENCE",
            "Full Stack Developer (Flutter + Backend + Deployments) [Promoted]"
                "SecureHops www.securehops.com\nSept 2023- Jan 2025\nDeveloped cross-platform mobile apps using Flutter and Firebase\n.Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.\n. Implemented CI/CD pipelines and cloud deployments (AWS/GCP)\n.Promoted for delivering high-quality solutions and mentoring junior developers.\n\n"
                "Team Lead (Flutter + Backend) [Promoted]"
                "SecureHops | www.securehops.com\nJan 2023 - Jan 2025\n. Developed cross-platform mobile apps using Flutter and Firebase.\n. Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.\nImplemented CI/CD pipelines and cloud deployments (AWS/GCP).\nPromoted for delivering high-quality solutions and mentoring junior developers.\n\n"
                "Senior Flutter Developer + Backend [Promoted]\n"
                "SecureHops | www.securehops.com\nJuly 2022 - Jan 2025\nDeveloped cross-platform mobile apps using Flutter and Firebase.\nIntegrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.\n. Implemented CI/CD pipelines and cloud deployments (AWS/GCP).\nPromoted for delivering high-quality solutions and mentoring junior developers.\n\n"
                "Flutter Developer\n"
                "TYDIUP LIMITED\nApril 2024 - Sept 2025\nDesigned and developed a mobile app to connect customers with on-demand cleaning services across the UK.\n Implemented user-friendly booking, scheduling, and service management features.\n Built secure payment and customer profile modules to streamline the service process.\n\n"
                "Flutter Developer\n"
                "Salamgram.inc\nMar 2019-Jan 2025\nAs a Flutter Developer, Contributing to the success of Salamly: Muslim Daily App a comprehensive app for\nMuslimes with 50K + download\nDeveloped features for daily daily prayers, Quran and Islamic tools to enhance user engagement\nPlayed a key role in achieving over 50,000 downloads through optimized performance and user-focused updates\n\n"
                "Flutter Developer\n"
                "Fiverr | Upwork\nApril 2020 - Sept 2022\n. Worked as a Freelance Flutter Developer on Fiverr, Upwork delivering high quality flutter and backend solutions.\n Completed diverse projects with a focus on mobile apps, APIs, and scalable backend systems\n Maintained a Strong reputation through timely delivery, attention to detail, and excellent client communication\nHelped clients achieve their goals with tailored, innovative solutions\n\n"
                "Flutter Developer\n"
                "Sendsorta\nSept 2024- Dec 2024\nDelivered high-quality solutions with strong technical expertise, ensuring tasks of any size were completed\nefficiently.\nApplied leadership skills to manage projects holistically and drive team success.\nContributed proactively by suggesting innovative ideas beyond assigned tickets.\nRecognized for being a reliable asset to teams and projects in Flutter/FlutterFlow development.\n\n",
          ),
          // pw.SizedBox(height: 20),
          _pdfSection(
            "EDUCATION",
            ".Bachelors in Information Technology\nUniversity of Punjab Lahore\n2019-2023\n\n"
                ".Fs.c Pre-Engineering\nIslamia College, Lahore\n2016-2019\n\n"
                ".Matric\nIslamia High School, Lahore\n2014-2016",
          ),
        ],
      ),
    );

    return pdf.save();
  }

  pw.Widget _pdfSection(String title, String content) {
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
          pw.Padding(
            padding: pw.EdgeInsets.only(right: 20),
            child: pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.SizedBox(
                  height: 5,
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
                pw.SizedBox(width: 1),
                // pw.Expanded(
                // child:
                pw.Text(content, style: pw.TextStyle(fontSize: 12)),
                // ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
