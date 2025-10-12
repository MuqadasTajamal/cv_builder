import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class PracticeScreen extends StatefulWidget {
  const PracticeScreen({super.key});

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  Future<void> _printResume() async {
    final pdf = pw.Document();

    // ✅ Load Fonts (Fix Helvetica Unicode error)
    // final  = pw.Font.ttf(
    //   await rootBundle.load('assets/fonts/OpenSans-Regular.ttf'),
    // );
    // final boldFont = pw.Font.ttf(
    //   await rootBundle.load('assets/fonts/OpenSans-Bold.ttf'),
    // );

    final imageData = await rootBundle.load('images/m.png');
    final profileImage = pw.MemoryImage(imageData.buffer.asUint8List());

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(0),
        build: (context) {
          return [
            pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                // ✅ SIDEBAR (repeat every page)
                _buildSidebar(profileImage),

                // ✅ RIGHT CONTENT
                pw.Expanded(
                  child: pw.Container(
                    padding: const pw.EdgeInsets.all(16),
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          "SHELAH MARIE",
                          style: pw.TextStyle(
                            fontSize: 22,
                            color: PdfColors.indigo,
                          ),
                        ),
                        pw.Text(
                          "Web Developer",
                          style: pw.TextStyle(
                            fontSize: 12,
                            color: PdfColors.grey700,
                          ),
                        ),
                        pw.SizedBox(height: 10),
                        pw.Text(
                          "Experienced Web Developer with 5+ years of experience in IT industry. Excellent at solving problems, improving processes, and managing teams.",
                          style: pw.TextStyle(fontSize: 10),
                        ),
                        pw.SizedBox(height: 20),

                        _sectionTitle("EXPERIENCE"),
                        _experience(
                          "Jan 2020 - Dec 2020",
                          "Shacara Technologies - Abuja",
                          "Web Developer",
                          "Managed documentation, audits, and resolved technical issues.",
                        ),
                        _experience(
                          "Apr 2021 - Jul 2023",
                          "Cyber Technologies - Abuja",
                          "UI Designer",
                          "Created mobile-responsive interfaces, enhanced UX.",
                        ),
                        _experience(
                          "2024 - Present",
                          "Global Tech Hub",
                          "Lead Developer",
                          "Working on Flutter-based cross-platform solutions.",
                        ),

                        pw.SizedBox(height: 20),
                        _sectionTitle("PROJECTS"),
                        _bulletText("Portfolio Website using Flutter Web"),
                        _bulletText(
                          "E-commerce App (with Firebase Authentication)",
                        ),
                        _bulletText(
                          "PDF Resume Builder App (using pdf package)",
                        ),

                        pw.SizedBox(height: 20),
                        _sectionTitle("EDUCATION"),
                        _experience(
                          "2016 - 2020",
                          "Kings College",
                          "B.Sc. Computer Science",
                          "Graduated with distinction",
                        ),
                        _experience(
                          "2021 - 2022",
                          "TechBridge Institute",
                          "Masters in Software Engineering",
                          "",
                        ),

                        pw.SizedBox(height: 20),
                        _sectionTitle("CERTIFICATES"),
                        _bulletText("FSLC - Jan 2020"),
                        _bulletText("SSLC - Jul 2020"),
                        _bulletText("NYSC - Jul 2020"),

                        pw.SizedBox(height: 20),
                        _sectionTitle("AWARDS"),
                        _bulletText("Cisco Tech 2001"),
                        _bulletText("Best Staff of the Month 2004"),
                        _bulletText("Diploma in Networking 2002"),

                        pw.SizedBox(height: 20),
                        _sectionTitle("PUBLICATIONS"),
                        pw.Text(
                          "Published IT research papers on software development and problem-solving strategies.",
                          style: pw.TextStyle(fontSize: 10),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ];
        },
      ),
    );

    await Printing.layoutPdf(onLayout: (format) async => pdf.save());
  }

  // 🟣 Sidebar (left)
  pw.Widget _buildSidebar(
    pw.ImageProvider image,
    // pw.Font regular,
    // pw.Font bold,
  ) {
    return pw.Container(
      width: 160,
      color: PdfColors.grey800,
      padding: const pw.EdgeInsets.all(12),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.center,
        children: [
          pw.ClipOval(child: pw.Image(image, width: 100, height: 100)),
          pw.SizedBox(height: 16),
          _sideTitle("CONTACT"),
          _sideText("08135331603"),
          _sideText("shelahmarie@gmail.com"),
          _sideText("No 9 Lungi Street"),
          _sideText("12/12/1990"),
          _sideText("Female"),
          _sideText("Single"),
          _sideText("American Samoa"),

          pw.SizedBox(height: 16),
          _sideTitle("SKILLS"),
          _skill("Communication", 0.9),
          _skill("Programming", 0.8),
          _skill("UI Design", 0.7),
          _skill("Video Editing", 0.6),

          pw.SizedBox(height: 16),
          _sideTitle("SOFTWARE"),
          _skill("Corel Draw", 0.6),
          _skill("Photoshop", 0.7),
          _skill("MS Word", 0.9),
          _skill("MS Excel", 0.8),

          pw.SizedBox(height: 16),
          _sideTitle("LANGUAGE"),
          _skill("English", 0.9),
          _skill("French", 0.6),
          _skill("Yoruba", 0.5),

          pw.SizedBox(height: 16),
          _sideTitle("HOBBIES"),
          _sideText("Reading, Traveling, Coding"),
        ],
      ),
    );
  }

  // ---------- PDF helper widgets ----------
  pw.Widget _sectionTitle(String title) => pw.Padding(
    padding: const pw.EdgeInsets.only(bottom: 4),
    child: pw.Text(
      title,
      style: pw.TextStyle(color: PdfColors.purple, fontSize: 12),
    ),
  );

  pw.Widget _experience(String date, String place, String role, String desc) =>
      pw.Padding(
        padding: const pw.EdgeInsets.only(bottom: 8),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(
              date,
              style: pw.TextStyle(fontSize: 9, color: PdfColors.purple),
            ),
            pw.Text(
              place,
              style: pw.TextStyle(fontSize: 11, color: PdfColors.black),
            ),
            pw.Text(
              role,
              style: pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
            ),
            if (desc.isNotEmpty)
              pw.Text(desc, style: pw.TextStyle(fontSize: 9)),
          ],
        ),
      );

  pw.Widget _bulletText(String text) => pw.Padding(
    padding: const pw.EdgeInsets.only(left: 6, bottom: 2),
    child: pw.Row(
      children: [
        pw.Text(
          "• ",
          style: pw.TextStyle(fontSize: 10, color: PdfColors.purple),
        ),
        pw.Expanded(child: pw.Text(text, style: pw.TextStyle(fontSize: 10))),
      ],
    ),
  );

  pw.Widget _sideTitle(String title) => pw.Padding(
    padding: const pw.EdgeInsets.symmetric(vertical: 4),
    child: pw.Text(
      title,
      style: pw.TextStyle(color: PdfColors.purple, fontSize: 11),
    ),
  );

  pw.Widget _sideText(String text) => pw.Text(
    text,
    textAlign: pw.TextAlign.center,
    style: pw.TextStyle(fontSize: 8, color: PdfColors.white),
  );

  pw.Widget _skill(String name, double level) => pw.Padding(
    padding: const pw.EdgeInsets.only(bottom: 4),
    child: pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(name, style: pw.TextStyle(fontSize: 8, color: PdfColors.white)),
        pw.LinearProgressIndicator(
          value: level,
          backgroundColor: PdfColors.grey,
          valueColor: PdfColors.blue300,
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Resume"),
        actions: [
          IconButton(icon: const Icon(Icons.print), onPressed: _printResume),
        ],
      ),
      body: const Center(
        child: Text(
          "Click print icon to generate full multi-page CV",
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}
