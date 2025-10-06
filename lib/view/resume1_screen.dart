import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class Resume1Screen extends StatelessWidget {
  const Resume1Screen({super.key});

  // ✅ Generate PDF (same UI as screen)
  Future<Uint8List> _generatePdf() async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(30),
        build: (context) => [
          // Header
          pw.Center(
            child: pw.Column(
              children: [
                pw.Container(
                  height: 50,
                  width: double.infinity,
                  color: PdfColor.fromHex("#EFEBF6"),
                  padding: const pw.EdgeInsets.symmetric(
                    vertical: 6,
                    horizontal: 12,
                  ),
                  child: pw.Center(
                    child: pw.Text(
                      "Janna Gardner",
                      style: pw.TextStyle(
                        fontSize: 24,
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.black,
                      ),
                    ),
                  ),
                ),
                pw.SizedBox(height: 6),
                pw.Text(
                  "4567 Main Street, Chicago, IL 96532 . (123) 555-0046 . janna@gardner.com",
                  style: const pw.TextStyle(fontSize: 10),
                  textAlign: pw.TextAlign.center,
                ),
              ],
            ),
          ),
          pw.SizedBox(height: 20),

          // Summary
          pw.Text(
            "Human Resources Generalist with six years of experience assisting with and fulfilling organization staffing needs. Adept at organizing, coordinating and executing HR projects and activities. Skilled in HR software and applicant tracking systems. Strong interpersonal and communication skills, with ability to work well with management, employees, and external agencies.",
            style: const pw.TextStyle(fontSize: 12),
            textAlign: pw.TextAlign.justify,
          ),
          pw.SizedBox(height: 20),

          _sectionTitle("Experience"),
          _jobEntry(
            "Human Resources Generalist",
            "Laurus Healthcare Company",
            "Chicago, Illinois",
            "2016 _ Present",
            "Coordinate and administer HR functions across multiple facilities. Ensure compliance with state and federal labor laws, develop and update HR policies, and assist in the hiring process.",
          ),
          _jobEntry(
            "HR Assistant",
            "Wellness Plus Healthcare",
            "Spokane, Ohio",
            "June 2009 _ August 2015",
            "Provided daily administrative support for HR director. Coordinated interviews, maintained employee files, and processed payroll.",
          ),

          _sectionTitle("Skills"),
          pw.Bullet(text: "Excellent communication and people skills"),
          pw.Bullet(text: "Proficient with applicant tracking systems"),
          pw.Bullet(text: "Project management software knowledge"),
          pw.Bullet(text: "Team player . Excellent filing skills"),
          pw.SizedBox(height: 20),

          _sectionTitle("Education"),
          _eduEntry(
            "XYZ University",
            "Master of Arts in Human Resources Management",
            "2007 _ 2009",
            "Lawrence, KS",
          ),
          _eduEntry(
            "ABC College",
            "Bachelor of Arts in Business",
            "2003 - 2007",
            "Lindenfield, IL",
          ),

          _sectionTitle("Activities"),
          pw.Bullet(text: "SHRM . Member of university's Honor Society"),
          pw.Bullet(text: "Hiking . Travel"),
        ],
      ),
    );

    return pdf.save();
  }

  // 🔹 PDF Helpers
  static pw.Widget _sectionTitle(String title) => pw.Padding(
    padding: const pw.EdgeInsets.only(top: 5, bottom: 8),
    child: pw.Container(
      color: PdfColor.fromHex("#EFEBF6"),
      child: pw.Text(
        title,
        style: pw.TextStyle(
          fontSize: 16,
          letterSpacing: 2,
          fontWeight: pw.FontWeight.bold,
          color: PdfColors.black,
        ),
      ),
    ),
  );

  static pw.Widget _jobEntry(
    String title,
    String company,
    String location,
    String date,
    String description,
  ) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 12),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            "$title _ $company",
            style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 3),

          pw.Text("$location . $date", style: const pw.TextStyle(fontSize: 10)),
          pw.Text(description, style: const pw.TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  static pw.Widget _eduEntry(
    String school,
    String degree,
    String date,
    String location,
  ) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 10),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(school, style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 3),
          pw.Text("$degree . $date", style: const pw.TextStyle(fontSize: 12)),
          pw.SizedBox(height: 3),

          pw.Text(location, style: const pw.TextStyle(fontSize: 10)),
        ],
      ),
    );
  }

  // 🔹 Flutter UI (same as PDF)
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Resume Preview"),
        actions: [
          IconButton(
            icon: const Icon(Icons.print),
            onPressed: () async {
              await Printing.layoutPdf(
                onLayout: (format) async => await _generatePdf(),
              );
            },
          ),
        ],
      ),
      body: _buildPreviewUI(),
    );
  }

  Widget _buildPreviewUI() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Center(
            child: Column(
              children: [
                Container(
                  height: 50,
                  width: double.infinity,
                  color: Color(0xffEFEBF6),
                  padding: const EdgeInsets.symmetric(
                    vertical: 6,
                    horizontal: 12,
                  ),
                  child: Center(
                    child: const Text(
                      "Janna Gardner",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  "4567 Main Street, Chicago, IL 96532 . (123) 555-0046 . janna@gardner.com",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 10),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Summary
          const Text(
            "Human Resources Generalist with six years of experience assisting with and fulfilling organization staffing needs. Adept at organizing, coordinating and executing HR projects and activities. Skilled in HR software and applicant tracking systems. Strong interpersonal and communication skills, with ability to work well with management, employees, and external agencies.",
            style: TextStyle(fontSize: 12),
            textAlign: TextAlign.justify,
          ),
          const SizedBox(height: 20),

          _sectionUI("Experience"),
          _jobEntryUI(
            "Human Resources Generalist",
            "Laurus Healthcare Company",
            "Chicago, Illinois",
            "2016 _Present",
            "Coordinate and administer HR functions across multiple facilities. Ensure compliance with state and federal labor laws, develop and update HR policies, and assist in the hiring process.",
          ),
          _jobEntryUI(
            "HR Assistant",
            "Wellness Plus Healthcare",
            "Spokane, Ohio",
            "June 2009 _ August 2015",
            "Provided daily administrative support for HR director. Coordinated interviews, maintained employee files, and processed payroll.",
          ),

          _sectionUI("Skills"),
          const Text("• Excellent communication and people skills"),
          const Text("• Proficient with applicant tracking systems"),
          const Text("• Project management software knowledge"),
          const Text("• Team player . Excellent filing skills"),
          const SizedBox(height: 20),

          _sectionUI("Education"),
          _eduEntryUI(
            "XYZ University",
            "Master of Arts in Human Resources Management",
            "2007 _ 2009",
            location: "Lawrence, KS",
          ),
          _eduEntryUI(
            "ABC College",
            "Bachelor of Arts in Business",
            "2003_ 2007",
            location: "Lindenfield, IL",
          ),

          _sectionUI("Activities"),
          const Text("• SHRM . Member of university's Honor Society"),
          const Text("• Hiking . Travel"),
        ],
      ),
    );
  }

  // 🔹 Flutter UI helpers
  Widget _sectionUI(String title) => Padding(
    padding: const EdgeInsets.only(top: 16, bottom: 8),
    child: Container(
      // height: 50,
      // width: double.infinity,
      color: Color(0xffEFEBF6),
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
    ),
    // Text(
    //   title,
    //   style: TextStyle(
    //     fontSize: 16,
    //     fontWeight: FontWeight.bold,
    //     color: Colors.purple.shade800,
    //   ),
    // ),
  );

  Widget _jobEntryUI(
    String title,
    String company,
    String location,
    String date,
    String description,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$title _ $company",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Text("$location . $date", style: const TextStyle(fontSize: 10)),
          Text(description, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget _eduEntryUI(
    String school,
    String degree,
    String date, {
    required String location,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(school, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text("$degree . $date", style: const TextStyle(fontSize: 12)),
          Text(location, style: const TextStyle(fontSize: 10)),
        ],
      ),
    );
  }
}
