import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class Resume5Screen extends StatelessWidget {
  Resume5Screen({super.key});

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
                height: PdfPageFormat.a4.height,
                color: PdfColors.blue300,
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
                              font: pw.Font.helveticaBold(),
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
                              font: pw.Font.helveticaBold(),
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
                              font: pw.Font.helveticaBold(),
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
                              font: pw.Font.helveticaBold(),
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
                      pw.Container(height: 2, color: PdfColors.blue300),
                      pw.SizedBox(height: 20),
                      sectionTitle("WORK EXPERIENCE"),
                      pw.SizedBox(height: 10),

                      pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.start,
                        crossAxisAlignment: pw.CrossAxisAlignment.start,

                        children: [
                          pw.Column(
                            // crossAxisAlignment: pw.CrossAxisAlignment.start,
                            mainAxisAlignment: pw.MainAxisAlignment.start,
                            children: [
                              pw.Container(
                                height: 10,
                                width: 10,
                                decoration: pw.BoxDecoration(
                                  shape: pw.BoxShape.circle,
                                  color: PdfColors.blue300,
                                ),
                              ),
                              pw.Container(
                                height: 60,
                                width: 2,
                                color: PdfColors.blue300,
                              ),
                              pw.Container(
                                height: 10,
                                width: 10,
                                decoration: pw.BoxDecoration(
                                  shape: pw.BoxShape.circle,
                                  color: PdfColors.blue300,
                                ),
                              ),
                              pw.Container(
                                height: 60,
                                width: 2,
                                color: PdfColors.blue300,
                              ),
                              pw.Container(
                                height: 10,
                                width: 10,
                                decoration: pw.BoxDecoration(
                                  shape: pw.BoxShape.circle,
                                  color: PdfColors.blue300,
                                ),
                              ),
                              pw.Container(
                                height: 50,
                                width: 2,
                                color: PdfColors.blue300,
                              ),
                            ],
                          ),

                          pw.SizedBox(width: 10),

                          pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            mainAxisAlignment: pw.MainAxisAlignment.start,
                            children: [
                              pw.Text(
                                "2010 - 2021 ",
                                style: pw.TextStyle(
                                  fontSize: 11,
                                  color: PdfColors.black,
                                ),
                              ),
                              pw.SizedBox(height: 6),
                              pw.Text(
                                "Lorem ipsum dolor sit amet.",
                                style: pw.TextStyle(
                                  fontSize: 13,
                                  font: pw.Font.timesBold(),
                                  color: PdfColors.black,
                                ),
                              ),
                              pw.SizedBox(height: 4),
                              pw.Text(
                                "Lorem ipsum dolor sit amet consectetur adipisicing elit.\nNostrum, voluptatibus!",
                                style: const pw.TextStyle(
                                  fontSize: 10,
                                  color: PdfColors.grey700,
                                ),
                              ),
                              pw.SizedBox(height: 10),

                              pw.Text(
                                "2010 - 2021 ",
                                style: pw.TextStyle(
                                  fontSize: 11,
                                  color: PdfColors.black,
                                ),
                              ),
                              pw.SizedBox(height: 6),
                              pw.Text(
                                "Lorem ipsum dolor sit amet.",
                                style: pw.TextStyle(
                                  fontSize: 13,
                                  font: pw.Font.timesBold(),
                                  color: PdfColors.black,
                                ),
                              ),
                              pw.SizedBox(height: 4),
                              pw.Text(
                                "Lorem ipsum dolor sit amet consectetur adipisicing elit.\nNostrum, voluptatibus!",
                                style: const pw.TextStyle(
                                  fontSize: 10,
                                  color: PdfColors.grey700,
                                ),
                              ),
                              pw.SizedBox(height: 10),

                              pw.Text(
                                "2010 - 2021 ",
                                style: pw.TextStyle(
                                  fontSize: 11,
                                  color: PdfColors.black,
                                ),
                              ),
                              pw.SizedBox(height: 6),
                              pw.Text(
                                "Lorem ipsum dolor sit amet.",
                                style: pw.TextStyle(
                                  fontSize: 13,
                                  font: pw.Font.timesBold(),
                                  color: PdfColors.black,
                                ),
                              ),
                              pw.SizedBox(height: 4),
                              pw.Text(
                                "Lorem ipsum dolor sit amet consectetur adipisicing elit.\nNostrum, voluptatibus!",
                                style: const pw.TextStyle(
                                  fontSize: 10,
                                  color: PdfColors.grey700,
                                ),
                              ),
                            ],
                          ),
                          // ),
                        ],
                      ),

                      pw.SizedBox(height: 20),
                      pw.Container(height: 2, color: PdfColors.blue300),
                      pw.SizedBox(height: 20),
                      sectionTitle("EDUCATION"),
                      pw.SizedBox(height: 10),

                      pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.start,
                        crossAxisAlignment: pw.CrossAxisAlignment.start,

                        children: [
                          pw.Column(
                            // crossAxisAlignment: pw.CrossAxisAlignment.start,
                            mainAxisAlignment: pw.MainAxisAlignment.start,
                            children: [
                              pw.Container(
                                height: 10,
                                width: 10,
                                decoration: pw.BoxDecoration(
                                  shape: pw.BoxShape.circle,
                                  color: PdfColors.blue300,
                                ),
                              ),
                              pw.Container(
                                height: 60,
                                width: 2,
                                color: PdfColors.blue300,
                              ),
                              pw.Container(
                                height: 10,
                                width: 10,
                                decoration: pw.BoxDecoration(
                                  shape: pw.BoxShape.circle,
                                  color: PdfColors.blue300,
                                ),
                              ),
                              pw.Container(
                                height: 50,
                                width: 2,
                                color: PdfColors.blue300,
                              ),
                              // pw.Container(
                              //   height: 10,
                              //   width: 10,
                              //   decoration: pw.BoxDecoration(
                              //     shape: pw.BoxShape.circle,
                              //     color: PdfColors.blue300,
                              //   ),
                              // ),
                              // pw.Container(
                              //   height: 50,
                              //   width: 2,
                              //   color: PdfColors.blue300,
                              // ),
                            ],
                          ),

                          pw.SizedBox(width: 10),

                          pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            mainAxisAlignment: pw.MainAxisAlignment.start,
                            children: [
                              pw.Text(
                                "2010 - 2021 ",
                                style: pw.TextStyle(
                                  fontSize: 11,
                                  color: PdfColors.black,
                                ),
                              ),
                              pw.SizedBox(height: 6),
                              pw.Text(
                                "Web Designing (Texas University)",
                                style: pw.TextStyle(
                                  fontSize: 13,
                                  font: pw.Font.timesBold(),
                                  color: PdfColors.black,
                                ),
                              ),
                              pw.SizedBox(height: 4),
                              pw.Text(
                                "Lorem ipsum dolor sit amet consectetur adipisicing elit.\nNostrum, voluptatibus!",
                                style: const pw.TextStyle(
                                  fontSize: 10,
                                  color: PdfColors.grey700,
                                ),
                              ),
                              pw.SizedBox(height: 10),

                              pw.Text(
                                "2010 - 2021 ",
                                style: pw.TextStyle(
                                  fontSize: 11,
                                  color: PdfColors.black,
                                ),
                              ),
                              pw.SizedBox(height: 6),
                              pw.Text(
                                "Texas International School",
                                style: pw.TextStyle(
                                  fontSize: 13,
                                  font: pw.Font.timesBold(),
                                  color: PdfColors.black,
                                ),
                              ),
                              pw.SizedBox(height: 4),
                              pw.Text(
                                "Lorem ipsum dolor sit amet consectetur adipisicing elit.\nNostrum, voluptatibus!",
                                style: const pw.TextStyle(
                                  fontSize: 10,
                                  color: PdfColors.grey700,
                                ),
                              ),
                            ],
                          ),
                          // ),
                        ],
                      ),

                      pw.SizedBox(height: 20),

                      pw.Container(height: 2, color: PdfColors.blue300),
                      pw.SizedBox(height: 20),
                      sectionTitle("HOBBY"),
                      pw.SizedBox(height: 10),
                      pw.Row(
                        children: [
                          hobbyCircle("Reading"),
                          pw.Container(
                            height: 2,
                            width: 20,
                            color: PdfColors.blue300,
                          ),
                          hobbyCircle("Game"),
                          pw.Container(
                            height: 2,
                            width: 20,
                            color: PdfColors.blue300,
                          ),
                          hobbyCircle("Music"),
                          pw.Container(
                            height: 2,
                            width: 20,
                            color: PdfColors.blue300,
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
        color: PdfColors.blue300,
        font: pw.Font.helveticaBold(),
        fontWeight: pw.FontWeight.bold,
        fontSize: 16,
      ),
    ),
  );
  static pw.Widget timelineItem(String year, String title) {
    return pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Container(
          child: pw.Column(
            children: [
              pw.Container(
                height: 10,
                width: 10,
                decoration: const pw.BoxDecoration(
                  color: PdfColors.blue300,
                  shape: pw.BoxShape.circle,
                ),
              ),
              pw.Container(
                height: 45,
                width: 2,
                decoration: const pw.BoxDecoration(color: PdfColors.blue300),
              ),
            ],
          ),
        ),
        pw.SizedBox(width: 8),

        pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(
              year,
              style: pw.TextStyle(fontSize: 11, color: PdfColors.grey700),
            ),
            pw.SizedBox(height: 2),
            pw.Text(
              title,
              style: pw.TextStyle(
                fontSize: 12,
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.grey800,
              ),
            ),
            pw.SizedBox(height: 1),
            pw.Text(
              "Lorem ipsum dolor sit amet consectetur adipisicing elit.\n Nostrum, voluptatibus!",
              style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
            ),
          ],
        ),
      ],
    );
    // );
  }

  static pw.Widget skillBar(String skill, double value) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 3),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            skill,
            style: const pw.TextStyle(color: PdfColors.white, fontSize: 10),
          ),
          pw.SizedBox(height: 4),
          pw.Row(
            children: [
              // progress bar
              pw.Expanded(
                child: pw.LinearProgressIndicator(
                  value: value,
                  backgroundColor: PdfColor.fromInt(0xff05ADE7),
                  valueColor: PdfColors.white,
                  minHeight: 4,
                ),
              ),
              pw.SizedBox(width: 6),
              // percentage text
              pw.Text(
                "${(value * 100).toInt()}%",
                style: const pw.TextStyle(color: PdfColors.white, fontSize: 10),
              ),
            ],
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
        border: pw.Border.all(color: PdfColors.blue300, width: 2),
        shape: pw.BoxShape.circle,
      ),
      child: pw.Text(
        text,
        style: const pw.TextStyle(fontSize: 12, color: PdfColors.blue400),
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
