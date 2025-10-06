import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class Pdf6Screen extends StatelessWidget {
  const Pdf6Screen({super.key});

  // 🔹 PDF generate karne ka function
  Future<void> _printCV() async {
    final pdf = pw.Document();
    pdf.addPage(
      pw.MultiPage(
        margin: const pw.EdgeInsets.only(
          top: 60, // 👈 yahan top ka gap set karo
          left: 30,
          right: 30,
          bottom: 40,
        ),
        // <-- yahan MultiPage kar diya
        pageFormat: PdfPageFormat.a4,
        // margin: const pw.EdgeInsets.all(20),
        build: (pw.Context context) {
          return [
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                // Header
                pw.Text(
                  "James Miller",
                  style: pw.TextStyle(
                    fontSize: 35,
                    font: pw.Font.timesBold(),
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 5),
                pw.Text(
                  "44 Shirley Ave. West Chicapo, IL 60658, 959-428-6942",
                  style: const pw.TextStyle(fontSize: 10),
                ),
                pw.Text(
                  "jmiller@gmail.com",
                  style: const pw.TextStyle(fontSize: 10),
                ),
                pw.SizedBox(height: 20),

                _buildSectionTitle("PROFESSIONAL SUMMARY"),
                pw.Container(
                  height: 2,
                  width: double.infinity,
                  color: PdfColors.black,
                ),
                pw.SizedBox(height: 10),
                pw.Text(
                  "A highly resourceful, flexible, innovative, and enthusiastic project manager... "
                  "Keen to find a challenging position within an ambitious company. "
                  "Motivated Flutter Developer with hands-on experience in building responsive and user-friendly mobile applications. "
                  "Skilled in Dart, Flutter, and Firebase. Seeking to leverage coding expertise and problem-solving skills in a dynamic software development role.",
                  style: const pw.TextStyle(fontSize: 12),
                ),
                pw.SizedBox(height: 20),

                _buildSectionTitle("EMPLOYMENT HISTORY"),
                pw.Container(
                  height: 2,
                  width: double.infinity,
                  color: PdfColors.black,
                ),
                pw.SizedBox(height: 10),
                _buildJobEntry(
                  title: "IT Technician, International Mobilities",
                  location: "Birmingham",
                  date: "Oct. 2015 - Apr. 2016",
                  description:
                      "Operate and maintain information systems\nFacilitating system utilization",
                ),
                pw.SizedBox(height: 15),
                _buildJobEntry(
                  title: "IT Project Manager, Telecommunicado Ltd",
                  location: "Birmingham",
                  date: "May 2017 - Current",
                  description:
                      "Lead a team of technical staff\nPlanning, procurement and execution of projects",
                ),
                pw.SizedBox(height: 20),

                _buildSectionTitle("EDUCATION"),
                pw.Container(
                  height: 2,
                  width: double.infinity,
                  color: PdfColors.black,
                ),
                pw.SizedBox(height: 10),
                _buildEduEntry(
                  school: "Bournville School Secondary School",
                  location: "Bournville",
                  date: "Sep. 1999 - May 2007",
                  detail:
                      "10 GCSEs including Maths (A), Business Studies (B), ICT (C)",
                ),
                _buildEduEntry(
                  school: "Wasewood Heath Technology College",
                  location: "Bournville",
                  date: "Sep. 1999 - May 2007",
                  detail: "Intermediate in Science (ICS)",
                ),
                _buildEduEntry(
                  school: "City University",
                  location: "Bournville",
                  date: "Sep. 1999 - May 2007",
                  detail: "Bachelor of Computer Science (BSCS)",
                ),
                pw.SizedBox(height: 30),

                _buildSectionTitle("HONORS"),
                pw.Container(
                  height: 2,
                  width: double.infinity,
                  color: PdfColors.black,
                ),
                pw.SizedBox(height: 10),
                _buildEduEntry(
                  school: "Wasewood Heath Technology College",
                  location: "Wasewood",
                  date: "Jan. 2005 - Jun. 2007",
                  detail:
                      "ICT (B), Maths (C), Biology (B)\nExcellent notes in everything.",
                ),
              ],
            ),
          ];
        },
      ),
    );

    await Printing.layoutPdf(onLayout: (format) async => pdf.save());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("CV Preview"),
        actions: [
          IconButton(icon: const Icon(Icons.print), onPressed: _printCV),
        ],
      ),
      body: _buildPreviewUI(),
    );
  }

  // ================== 🔹 FLUTTER UI PREVIEW 🔹 ==================
  Widget _buildPreviewUI() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "James Miller",
            style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          const Text(
            "44 Shirley Ave. West Chicapo, IL 60658, 959-428-6942",
            style: TextStyle(fontSize: 12),
          ),
          const Text("jmiller@gmail.com", style: TextStyle(fontSize: 12)),
          const SizedBox(height: 20),

          const Text(
            "PROFESSIONAL SUMMARY",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          // const Divider(),
          const SizedBox(height: 20),

          Container(height: 2, width: double.infinity, color: Colors.black),
          const SizedBox(height: 20),

          const Text(
            "A highly resourceful, flexible, innovative, and enthusiastic project manager... "
            "Motivated Flutter Developer with hands-on experience in building responsive and user-friendly mobile applications."
            "Motivated Flutter Developer with hands-on experience in building responsive and user-friendly mobile applications. "
            "Skilled in Dart, Flutter, and Firebase. Seeking to leverage coding expertise and problem-solving skills in a dynamic software development role.",
            style: TextStyle(fontSize: 12),
          ),
          const SizedBox(height: 20),

          const Text(
            "EMPLOYMENT HISTORY",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const Divider(thickness: 2, color: Colors.black),
          _buildJobEntryUI(
            title: "IT Technician, International Mobilities",
            location: "Birmingham",
            date: "Oct. 2015 - Apr. 2016",
            description:
                "Operate and maintain information systems\nFacilitating system utilization",
          ),
          _buildJobEntryUI(
            title: "IT Project Manager, Telecommunicado Ltd",
            location: "Birmingham",
            date: "May 2017 - Current",
            description:
                "Lead a team of technical staff\nPlanning, procurement and execution of projects",
          ),

          const SizedBox(height: 20),
          const Text(
            "EDUCATION",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const Divider(thickness: 2, color: Colors.black),

          _buildEduEntryUI(
            school: "Bournville School Secondary School",
            location: "Bournville",
            date: "Sep. 1999 - May 2007",
            detail:
                "10 GCSEs including Maths (A), Business Studies (B), ICT (C)",
          ),
          _buildEduEntryUI(
            school: "Wasewood Heath Technology College",
            location: "Bournville",
            date: "Sep. 1999 - May 2007",
            detail: "Intermediate in Science (ICS)",
          ),
          _buildEduEntryUI(
            school: "City University",
            location: "Bournville",
            date: "Sep. 1999 - May 2007",
            detail: "Bachelor of Computer Science (BSCS)",
          ),

          const Text(
            "HONORS",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const Divider(thickness: 2, color: Colors.black),
          _buildEduEntryUI(
            school: "Wasewood Heath Technology College",
            location: "Wasewood",
            date: "Jan. 2005 - Jun. 2007",
            detail:
                "ICT (B), Maths (C), Biology (B)\nExcellent notes in everything.",
          ),
        ],
      ),
    );
  }

  // ================== 🔹 PDF HELPERS 🔹 ==================
  pw.Widget _buildSectionTitle(String title) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 8),
      child: pw.Text(
        title,
        style: pw.TextStyle(
          fontSize: 16,
          font: pw.Font.courierBold(),
          color: PdfColors.black,
        ),
      ),
    );
  }

  pw.Widget _buildJobEntry({
    required String title,
    required String location,
    required String date,
    required String description,
  }) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 12),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Expanded(
                child: pw.Text(
                  title,
                  style: pw.TextStyle(
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.black,
                  ),
                ),
              ),
              pw.Text(location, style: const pw.TextStyle(fontSize: 12)),
            ],
          ),
          pw.SizedBox(height: 3),
          pw.Text(date, style: const pw.TextStyle(fontSize: 12)),
          pw.SizedBox(height: 5),
          pw.Text(description, style: const pw.TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  pw.Widget _buildEduEntry({
    required String school,
    required String location,
    required String date,
    required String detail,
  }) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 12),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Expanded(
                child: pw.Text(
                  school,
                  style: pw.TextStyle(
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.black,
                  ),
                ),
              ),
              pw.Text(location, style: const pw.TextStyle(fontSize: 12)),
            ],
          ),
          pw.Text(date, style: const pw.TextStyle(fontSize: 12)),
          pw.SizedBox(height: 5),
          pw.Text(detail, style: const pw.TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  // ================== 🔹 FLUTTER HELPERS 🔹 ==================
  Widget _buildJobEntryUI({
    required String title,
    required String location,
    required String date,
    required String description,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              Text(location),
            ],
          ),
          Text(date, style: const TextStyle(fontSize: 12)),
          Text(description, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildEduEntryUI({
    required String school,
    required String location,
    required String date,
    required String detail,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  school,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              Text(location),
            ],
          ),
          Text(date, style: const TextStyle(fontSize: 12)),
          Text(detail, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
