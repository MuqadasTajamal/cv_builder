import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class ResumeScreen extends StatelessWidget {
  const ResumeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Resume"),
        actions: [
          IconButton(
            icon: const Icon(Icons.picture_as_pdf),
            onPressed: () async {
              await Printing.layoutPdf(
                onLayout: (format) async => await _buildPdf(format),
              );
            },
          ),
        ],
      ),
      body: const Center(child: Text("Click PDF icon to preview your Resume")),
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
        pageFormat: format,
        margin: const pw.EdgeInsets.all(24),
        build: (context) => [
          /// Header
          pw.Container(
            height: 6,
            color: PdfColor.fromHex("#A2383F"),
            width: double.infinity,
          ),
          pw.SizedBox(height: 20),

          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.ClipOval(
                child: pw.Image(
                  profileImage,
                  width: 90,
                  height: 90,
                  fit: pw.BoxFit.cover,
                ),
              ),
              pw.SizedBox(width: 20),
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    "ISHAAN AGARWAL",
                    style: pw.TextStyle(
                      fontSize: 24,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.black,
                    ),
                  ),
                  pw.SizedBox(height: 6),
                  pw.Text("New Delhi, India 110034"),
                  pw.Text("+91 22 5555 3345"),
                  pw.Text("i.agarwal@sample.in"),
                ],
              ),
            ],
          ),

          pw.SizedBox(height: 20),

          /// Sections
          _pdfSection(
            "PROFESSIONAL\n SUMMARY",
            "Full Stack Developer with 5+ years of experience in Flutter, backend services, \nand cloud deployments. "
                "Proven ability to design, develop, and deploy scalable\n applications with CI/CD pipelines. Passionate "
                "about problem-solving, AI-driven \ninnovations, and delivering high-quality user experiences.",
          ),

          _pdfSection(
            "CORE SKILLS",
            ". Flutter & Dart  . REST APIs & Node.js  . Firebase & Supabase\n"
                ". SQL & NoSQL Databases  . CI/CD Deployment  . Git/GitHub\n"
                ". Team Leadership  . Agile Development  . AI/ML Enthusiast",
          ),

          _pdfSection(
            "EXPERIENCE",
            "Full Stack Developer | SecureHops (Sept 2023 _ Present)\n"
                ". Leading Flutter + Backend projects, handling end-to-end deployments.\n"
                ". Designed secure APIs and integrated CI/CD pipelines.\n"
                ". Collaborated with cross-functional teams to deliver scalable solutions.\n\n"
                "Flutter Developer | Salamgram Inc (July 2022 _ Aug 2023)\n"
                ". Developed social and e-commerce features in Flutter apps.\n"
                ". Improved app performance by 30% with efficient state management.\n\n"
                "Junior Developer | Freelance (2019 _ 2021)\n"
                ". Built custom mobile apps for clients using Flutter.\n"
                ". Gained hands-on experience in Firebase, authentication, and cloud storage.\nn"
                "Full Stack Developer | SecureHops (Sept 2023 _ Present)\n"
                ". Leading Flutter + Backend projects, handling end-to-end deployments.\n"
                ". Designed secure APIs and integrated CI/CD pipelines.\n"
                ". Collaborated with cross-functional teams to deliver scalable solutions.\n\n"
                "Flutter Developer | Salamgram Inc (July 2022 _ Aug 2023)\n"
                ". Developed social and e-commerce features in Flutter apps.\n"
                ". Improved app performance by 30% with efficient state management.\n\n"
                "Junior Developer | Freelance (2019 _ 2021)\n"
                ". Built custom mobile apps for clients using Flutter.\n"
                ". Gained hands-on experience in Firebase, authentication, and cloud storage.",
          ),

          _pdfSection(
            "EDUCATION\n",
            " Bachelor of Science in Computer Science _ XYZ University (2022)\n"
                " Intermediate in Pre-Engineering _ ABC College (2018)\n"
                " Oxford Software Institute _ Financial Accounting (2018)",
          ),

          _pdfSection(
            "PROJECT\n HIGHLIGHTS",
            ". SecureHops Cloud Dashboard _ Full stack admin panel with CI/CD.\n"
                ". Salamgram Messenger _ Real-time chat with Firebase backend.\n"
                ". AI Resume Builder _ Flutter app with AI integration for CV generation.",
          ),
        ],
      ),
    );

    return pdf.save();
  }

  /// ---------- REUSABLE SECTION ----------
  pw.Widget _pdfSection(String title, String content) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 20.0),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            height: 2,
            width: 120,
            color: PdfColor.fromHex("#A2383F"),
          ),
          pw.Container(
            height: 2,
            width: double.infinity,
            color: PdfColor.fromHex("#A2383F"),
          ),
          pw.Container(
            height: 2,
            width: 120,
            color: PdfColor.fromHex("#A2383F"),
          ),
          pw.SizedBox(height: 6),

          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.start,
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                title,
                style: pw.TextStyle(
                  fontSize: 16,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColor.fromHex("#A2383F"),
                ),
              ),
              pw.SizedBox(width: 15),
              pw.Text(content, style: pw.TextStyle(fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}
