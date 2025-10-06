import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class PdfResumeScreen extends StatefulWidget {
  @override
  State<PdfResumeScreen> createState() => _PdfResumeScreenState();
}

class _PdfResumeScreenState extends State<PdfResumeScreen> {
  late Future<pw.MemoryImage> profileImage;

  @override
  void initState() {
    super.initState();
    profileImage = _loadProfileImage();
  }

  // Load Profile Image for PDF
  Future<pw.MemoryImage> _loadProfileImage() async {
    final data = await rootBundle.load("images/m.png");
    return pw.MemoryImage(data.buffer.asUint8List());
  }

  // Generate PDF
  Future<void> _printResume() async {
    final pdf = pw.Document();
    final image = await profileImage;

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: pw.EdgeInsets.zero,
        build: (context) => _buildPdfLayout(image),
      ),
    );

    await Printing.layoutPdf(onLayout: (format) async => pdf.save());
  }

  // ---------------- PDF Layout ----------------
  pw.Widget _buildPdfLayout(pw.MemoryImage profileImage) {
    return pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.start,
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        // Left Sidebar
        pw.Container(
          width: 180,
          color: PdfColors.grey800,
          padding: const pw.EdgeInsets.all(12),
          child: pw.Column(
            children: [
              pw.Container(
                child: pw.Image(profileImage, width: 100, height: 100),
              ),
              pw.SizedBox(height: 20),
              _pdfSectionTitle("CONTACT"),
              _pdfContact("08135331603"),
              _pdfContact("STEPHENCOL@GMAIL.COM"),
              _pdfContact("NO 9 LUNGI STREET"),
              _pdfContact("12/12/1990"),
              _pdfContact("FEMALE"),
              _pdfContact("SINGLE"),
              _pdfContact("AMERICAN SAMOA"),
              pw.SizedBox(height: 20),
              _pdfSectionTitle("SKILLS"),
              _pdfSkill("Good Communication", 0.2),
              _pdfSkill("Good In Customer Relations", 0.4),
              _pdfSkill("Programming", 0.6),
              _pdfSkill("Videographer", 0.8),
              pw.SizedBox(height: 20),
              _pdfSectionTitle("SOFTWARE"),
              _pdfSkill("Corel Draw", 0.6),
              _pdfSkill("Photoshop", 0.6),
              _pdfSkill("MS Word", 0.8),
              _pdfSkill("MS Excel", 1.0),
              pw.SizedBox(height: 20),
              _pdfSectionTitle("LANGUAGE"),
              _pdfSkill("French", 0.2),
              _pdfSkill("English", 0.4),
              _pdfSkill("Yoruba", 0.6),
              pw.SizedBox(height: 20),
              _pdfSectionTitle("HOBBIES"),
              _pdfContact("Reading, Traveling, Coding"),
            ],
          ),
        ),

        // Right Content
        pw.Expanded(
          child: pw.Container(
            padding: const pw.EdgeInsets.all(16),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Container(
                  height: 200,
                  width: double.infinity,
                  color: PdfColor.fromHex("#2B2B2B"),
                  child: pw.Column(
                    children: [
                      pw.Text(
                        "SHELAH MARIE",
                        style: pw.TextStyle(
                          fontSize: 22,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.indigo,
                        ),
                      ),
                      pw.Text(
                        "Web Developer",
                        style: pw.TextStyle(
                          fontSize: 14,
                          color: PdfColors.grey700,
                        ),
                      ),
                      pw.SizedBox(height: 10),
                      pw.Text(
                        "Experienced Web Developer with over 5 years of experience in IT. Excellent reputation for resolving problems, improving customer satisfaction, and driving operational improvements.",
                        style: pw.TextStyle(fontSize: 10),
                      ),
                    ],
                  ),
                ),

                pw.SizedBox(height: 20),
                _pdfSectionTitle("EXPERIENCE"),
                _pdfExperience(
                  "Jan 2020 - Dec 2020",
                  "Shacara Technologies - Abuja",
                  "Web Developer",
                  "Managed documentation, audits, resolved conflicts, and negotiated agreements.",
                ),
                _pdfExperience(
                  "Apr 2020 - Jul 2020",
                  "Cyber Technologies - Abuja",
                  "Designer",
                  "Resolved conflicts, created solutions, and managed quality audits.",
                ),
                pw.SizedBox(height: 20),
                _pdfSectionTitle("EDUCATION"),
                _pdfExperience(
                  "Jan 2020 - Nov 2020",
                  "City Royal Sec",
                  "SSCE",
                  "",
                ),
                _pdfExperience(
                  "Feb 2020 - Dec 2020",
                  "Kings College",
                  "Master's",
                  "",
                ),
                pw.SizedBox(height: 20),
                _pdfSectionTitle("CERTIFICATES"),
                _pdfContact("FSLC - Jan 2020"),
                _pdfContact("SSLC - Jul 2020"),
                _pdfContact("NYSC - Jul 2020"),
                pw.SizedBox(height: 20),
                _pdfSectionTitle("AWARDS"),
                _pdfContact("Cisco Tech 2001"),
                _pdfContact("Diploma in Networking 2002"),
                _pdfContact("Best Staff of the Month 2004"),
                pw.SizedBox(height: 20),
                _pdfSectionTitle("PUBLICATIONS"),
                _pdfContact(
                  "Published various IT-related research papers on software development and problem-solving strategies.",
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // PDF Helpers
  pw.Widget _pdfSectionTitle(String text) => pw.Padding(
    padding: const pw.EdgeInsets.symmetric(vertical: 6),
    child: pw.Text(
      text,
      style: pw.TextStyle(
        color: PdfColors.purple,
        fontWeight: pw.FontWeight.bold,
        fontSize: 12,
      ),
    ),
  );

  pw.Widget _pdfContact(String text) => pw.Padding(
    padding: const pw.EdgeInsets.symmetric(vertical: 2),
    child: pw.Text(
      text,
      style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
    ),
  );

  pw.Widget _pdfSkill(String name, double progress) => pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      pw.Text(name, style: pw.TextStyle(color: PdfColors.white, fontSize: 8)),
      pw.LinearProgressIndicator(
        value: progress,
        backgroundColor: PdfColors.grey,
        valueColor: PdfColors.blue300,
      ),
      pw.SizedBox(height: 4),
    ],
  );

  pw.Widget _pdfExperience(
    String date,
    String place,
    String role,
    String desc,
  ) => pw.Padding(
    padding: const pw.EdgeInsets.symmetric(vertical: 6),
    child: pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          date,
          style: pw.TextStyle(
            fontSize: 9,
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.purple,
          ),
        ),
        pw.Text(
          place,
          style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold),
        ),
        pw.Text(
          role,
          style: pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
        ),
        pw.Text(desc, style: const pw.TextStyle(fontSize: 9)),
      ],
    ),
  );

  // ---------------- Flutter UI Layout ----------------
  @override
  Widget build(BuildContext context) {
    var s = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Resume"),
        actions: [
          IconButton(icon: const Icon(Icons.print), onPressed: _printResume),
        ],
      ),
      body: Row(
        children: [
          // Left Sidebar
          SingleChildScrollView(
            child: Container(
              width: 180,
              color: Colors.grey.shade800,
              padding: const EdgeInsets.only(top: 20),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 150,
                      width: 150,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        image: DecorationImage(
                          image: AssetImage("images/m.png"),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Spacer(),
                        _uiSectionTitle("CONTACT"),
                        Container(
                          height: 2,
                          width: 20,
                          color: Color(0xff3625B0),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    _uiContact("08135331603"),
                    const SizedBox(height: 10),

                    _uiContact("STEPHENCOL@GMAIL.COM"),
                    const SizedBox(height: 10),

                    _uiContact("NO 9 LUNGI STREET"),
                    const SizedBox(height: 10),

                    _uiContact("12/12/1990"),
                    const SizedBox(height: 10),

                    _uiContact("FEMALE"),
                    const SizedBox(height: 10),
                    _uiContact("SINGLE"),
                    const SizedBox(height: 10),

                    _uiContact("AMERICAN SAMOA"),
                    const SizedBox(height: 20),
                    _uiSectionTitle("SKILLS"),
                    _uiSkill("Good Communication", 0.2),
                    _uiSkill("Good In Customer Relations", 0.4),
                    _uiSkill("Programming", 0.6),
                    _uiSkill("Videographer", 0.8),
                    const SizedBox(height: 20),
                    _uiSectionTitle("SOFTWARE"),
                    _uiSkill("Corel Draw", 0.6),
                    _uiSkill("Photoshop", 0.6),
                    _uiSkill("MS Word", 0.8),
                    _uiSkill("MS Excel", 1.0),
                    const SizedBox(height: 20),
                    _uiSectionTitle("LANGUAGE"),
                    _uiSkill("French", 0.2),
                    _uiSkill("English", 0.4),
                    _uiSkill("Yoruba", 0.6),
                    const SizedBox(height: 20),
                    _uiSectionTitle("HOBBIES"),
                    _uiContact("Reading, Traveling, Coding"),
                  ],
                ),
              ),
            ),
          ),

          // Right Content
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: s.width * 0.15,
                    width: double.infinity,
                    color: Color(0xff2B2B2B),
                    // color: Colors.grey.shade800,
                    padding: EdgeInsets.only(top: 20, left: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,

                      children: [
                        const Text(
                          "SHELAH MARIE",
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: Color(0xff3625B0),
                            // color: Colors.indigo,
                          ),
                        ),

                        const Text(
                          "Web Developer",
                          style: TextStyle(fontSize: 14, color: Colors.white),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          style: TextStyle(fontSize: 10, color: Colors.white),
                          "Experienced Web Developer with over 5 years of experience in IT. Excellent reputation for resolving problems, improving customer satisfaction, and driving operational improvements.",
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _uiSectionTitle("EXPERIENCE"),
                        _uiExperience(
                          "Jan 2020 - Dec 2020",
                          "Shacara Technologies - Abuja",
                          "Web Developer",
                          "Managed documentation, audits, resolved conflicts, and negotiated agreements.",
                        ),
                        _uiExperience(
                          "Apr 2020 - Jul 2020",
                          "Cyber Technologies - Abuja",
                          "Designer",
                          "Resolved conflicts, created solutions, and managed quality audits.",
                        ),
                        const SizedBox(height: 20),
                        _uiSectionTitle("EDUCATION"),
                        _uiExperience(
                          "Jan 2020 - Nov 2020",
                          "City Royal Sec",
                          "SSCE",
                          "",
                        ),
                        _uiExperience(
                          "Feb 2020 - Dec 2020",
                          "Kings College",
                          "Master's",
                          "",
                        ),
                        const SizedBox(height: 20),
                        _uiSectionTitle("CERTIFICATES"),
                        _uiContact("FSLC - Jan 2020"),
                        _uiContact("SSLC - Jul 2020"),
                        _uiContact("NYSC - Jul 2020"),
                        const SizedBox(height: 20),
                        _uiSectionTitle("AWARDS"),
                        _uiContact("Cisco Tech 2001"),
                        _uiContact("Diploma in Networking 2002"),
                        _uiContact("Best Staff of the Month 2004"),
                        const SizedBox(height: 20),
                        _uiSectionTitle("PUBLICATIONS"),
                        _uiContact(
                          "Published various IT-related research papers on software development and problem-solving strategies.",
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // UI Helpers
  Widget _uiSectionTitle(String text) => Text(
    text,
    style: const TextStyle(
      color: Color(0xff3625B0),
      fontWeight: FontWeight.bold,
      fontSize: 15,
    ),
  );

  Widget _uiContact(String text) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 2),
    child: Text(
      text,
      style: const TextStyle(color: Colors.white, fontSize: 10),
    ),
  );

  Widget _uiSkill(String name, double progress) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(name, style: const TextStyle(color: Colors.white, fontSize: 10)),
      LinearProgressIndicator(
        value: progress,
        backgroundColor: Colors.grey,
        color: Colors.blueAccent,
      ),
      const SizedBox(height: 4),
    ],
  );

  Widget _uiExperience(String date, String place, String role, String desc) =>
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              date,
              style: const TextStyle(
                fontSize: 11,
                color: Colors.purple,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              place,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
            ),
            Text(
              role,
              style: const TextStyle(fontSize: 11, color: Colors.black54),
            ),
            Text(desc),
          ],
        ),
      );
}
