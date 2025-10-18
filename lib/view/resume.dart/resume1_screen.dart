import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class Resume1Screen extends StatelessWidget {
  const Resume1Screen({super.key});

  Future<Uint8List> _generatePdf() async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        margin: const pw.EdgeInsets.all(10),
        pageFormat: PdfPageFormat.a4,
        build: (context) => [
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // 🔹 LEFT PANEL
              pw.Expanded(
                flex: 4,
                child: pw.Container(
                  // color: PdfColor.fromHex("#2C2C2C"),
                  padding: const pw.EdgeInsets.all(20),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      // HEADER
                      pw.Row(
                        crossAxisAlignment: pw.CrossAxisAlignment.center,
                        children: [
                          _pdfHexagonText(""),
                          pw.SizedBox(width: 10),
                          pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Text(
                                "JOSHUA LUO",
                                style: pw.TextStyle(
                                  font: pw.Font.helveticaBold(),
                                  fontSize: 26,
                                  // font: pw.Font.courierBold(),
                                  fontWeight: pw.FontWeight.bold,
                                  color: PdfColors.black,
                                ),
                              ),
                              pw.Text(
                                "Graphic Designer",
                                style: pw.TextStyle(
                                  fontSize: 14,
                                  color: PdfColor.fromHex("#3EB8AD"),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      pw.SizedBox(height: 60),

                      // ABOUT ME
                      _sectionTitle("ABOUT ME"),
                      pw.SizedBox(height: 15),
                      pw.Text(
                        "Hello! I am JOSHUA LUO, a passionate Graphic Designer with a flair for creating visually compelling designs that communicate ideas effectively.\n\n I specialize in branding, digital illustrations, social media graphics, and UI/UX design.With a keen eye for detail and a strong sense of color, typography, and layout",
                        style: pw.TextStyle(
                          color: PdfColors.black,
                          fontSize: 12,
                        ),
                      ),
                      pw.SizedBox(height: 20),

                      // EXPERIENCE
                      _sectionTitle("EXPERIENCE"),

                      pw.SizedBox(height: 15),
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
                                  color: PdfColor.fromHex("#40B9AE"),
                                ),
                              ),
                              pw.Container(
                                height: 70,
                                width: 2,
                                color: PdfColor.fromHex("#40B9AE"),
                              ),
                              pw.Container(
                                height: 10,
                                width: 10,
                                decoration: pw.BoxDecoration(
                                  shape: pw.BoxShape.circle,
                                  color: PdfColor.fromHex("#40B9AE"),
                                ),
                              ),
                              pw.Container(
                                height: 70,
                                width: 2,
                                color: PdfColor.fromHex("#40B9AE"),
                              ),
                              pw.Container(
                                height: 10,
                                width: 10,
                                decoration: pw.BoxDecoration(
                                  shape: pw.BoxShape.circle,
                                  color: PdfColor.fromHex("#40B9AE"),
                                ),
                              ),
                              pw.Container(
                                height: 70,
                                width: 2,
                                color: PdfColor.fromHex("#3EB8AD"),
                              ),
                            ],
                          ),

                          pw.SizedBox(width: 10),
                          pw.Flexible(
                            child: pw.Column(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              mainAxisAlignment: pw.MainAxisAlignment.start,
                              children: [
                                pw.Text(
                                  "Freelance Graphic Designer\n",
                                  style: pw.TextStyle(
                                    fontSize: 13,
                                    font: pw.Font.timesBold(),
                                    // fontWeight: pw.FontWeight.bold,
                                    color: PdfColors.black,
                                  ),
                                ),
                                pw.SizedBox(height: 3),

                                pw.Text(
                                  "Creating custom designs for clients worldwide including logos, social media graphics, and branding materials. Delivered projects that improved client engagement and brand visibility\n\n ",
                                  style: pw.TextStyle(
                                    fontSize: 11,
                                    // fontWeight: pw.FontWeight.bold,
                                    color: PdfColors.black,
                                  ),
                                ),
                                pw.Text(
                                  "Previous Company / Internship\n ",
                                  style: pw.TextStyle(
                                    font: pw.Font.timesBold(),
                                    fontSize: 13,
                                    // fontWeight: pw.FontWeight.bold,
                                    color: PdfColors.black,
                                  ),
                                ),
                                pw.SizedBox(height: 3),
                                pw.Text(
                                  "Assisted in designing marketing campaigns, brochures, and web graphics. Collaborated with the design team to develop creative solutions for client projects\n\n",
                                  style: pw.TextStyle(
                                    fontSize: 11,
                                    // fontWeight: pw.FontWeight.bold,
                                    color: PdfColors.black,
                                  ),
                                ),
                                pw.Text(
                                  "Tools & Skills ",
                                  style: pw.TextStyle(
                                    font: pw.Font.timesBold(),
                                    fontSize: 13,
                                    // fontWeight: pw.FontWeight.bold,
                                    color: PdfColors.black,
                                  ),
                                ),
                                pw.SizedBox(height: 3),

                                pw.Text(
                                  "Adobe Photoshop, Illustrator, Figma, Canva, After Effects, Branding, UI/UX Design, Typography, Digital Illustratio.\n\n\n ",
                                  style: pw.TextStyle(
                                    fontSize: 11,
                                    // fontWeight: pw.FontWeight.bold,
                                    color: PdfColors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      pw.SizedBox(height: 20),
                      // INTEREST
                      _sectionTitle("INTEREST"),
                      pw.SizedBox(height: 15),
                      pw.SizedBox(width: 15),
                      pw.Text(
                        "Video Games, Drawing, Reading, UI/UX",
                        // "Creative Designing and Digital Art\nExploring New Design Tools & \nTrendsPhotography and Editing\nReading & Learning New Skills\n\nTeam Collaboration and Creative Brainstorming",
                        style: const pw.TextStyle(
                          color: PdfColors.black,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // RIGHT PANEL
              pw.Expanded(
                flex: 3,
                child: pw.Container(
                  // color: PdfColor.fromHex("#F9F9F9"),
                  padding: const pw.EdgeInsets.only(top: 40),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      _sectionTitle("CONTACT ME", dark: true),
                      pw.SizedBox(height: 15),
                      pw.Row(
                        children: [
                          pw.Text(
                            "Mobile: ",
                            style: pw.TextStyle(
                              fontSize: 12,
                              color: PdfColor.fromHex("#3EB8AD"),
                            ),
                          ),
                          pw.Text(
                            "+92-300-1234567",
                            style: pw.TextStyle(
                              fontSize: 12,
                              color: PdfColors.black,
                            ),
                          ),
                        ],
                      ),
                      pw.SizedBox(height: 9),
                      pw.Row(
                        children: [
                          pw.Text(
                            "email: ",
                            style: pw.TextStyle(
                              fontSize: 12,
                              color: PdfColor.fromHex("#3EB8AD"),
                            ),
                          ),
                          pw.Text(
                            "demo@gmail.com",
                            style: pw.TextStyle(
                              fontSize: 12,
                              color: PdfColors.black,
                            ),
                          ),
                        ],
                      ),
                      pw.SizedBox(height: 9),
                      pw.Row(
                        children: [
                          pw.Text(
                            "facebook: ",
                            style: pw.TextStyle(
                              fontSize: 12,
                              color: PdfColor.fromHex("#3EB8AD"),
                            ),
                          ),
                          pw.Text(
                            "facebook.com/joshualuo",
                            style: pw.TextStyle(
                              fontSize: 12,
                              color: PdfColors.black,
                            ),
                          ),
                        ],
                      ),
                      pw.SizedBox(height: 20),
                      _sectionTitle("SKILLS", dark: true),
                      pw.SizedBox(height: 15),
                      _buildSkill("Photoshop", 0.8),
                      _buildSkill("Illustrator", 0.6),
                      _buildSkill("Figma", 0.7),
                      _buildSkill("After Effects", 0.5),
                      pw.SizedBox(height: 20),
                      _sectionTitle("CAPABILITIES", dark: true),
                      pw.SizedBox(height: 20),
                      pw.Row(
                        children: [
                          _pdfHexagonText("Branding"),
                          pw.SizedBox(width: 9),
                          _pdfHexagonText("Illustration"),
                        ],
                      ),
                      pw.Row(
                        children: [
                          pw.SizedBox(width: 37),
                          _pdfHexagonText("Draphic "),
                          pw.SizedBox(width: 9),
                          _pdfHexagonText("UI/UX"),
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

  //  Section Title Widget
  pw.Widget _sectionTitle(String title, {bool dark = false}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 8),
      child: pw.Row(
        children: [
          pw.Container(
            height: 17,
            width: 3,
            color: PdfColor.fromHex("#43BAAF"),
          ),
          pw.SizedBox(width: 5),
          pw.Text(
            title,
            style: pw.TextStyle(
              // font: pw.Font.courierBold(),
              fontSize: 16,
              // fontWeight: pw.FontWeight.bold,
              font: pw.Font.helveticaBold(),
              color: dark ? PdfColors.black : PdfColors.black,
            ),
          ),
        ],
      ),
    );
  }

  // Skill Bar Widget
  pw.Widget _buildSkill(String name, double level) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          name,
          style: pw.TextStyle(fontSize: 10, color: PdfColor.fromHex("#3EB8AD")),
        ),
        pw.SizedBox(height: 5),
        pw.Container(
          height: 15,
          width: double.infinity,
          decoration: pw.BoxDecoration(
            border: pw.Border(
              bottom: pw.BorderSide(color: PdfColor.fromHex("#3DC89F")),
              top: pw.BorderSide(color: PdfColor.fromHex("#3DC89F")),
              left: pw.BorderSide(color: PdfColor.fromHex("#3DC89F")),
              right: pw.BorderSide(color: PdfColor.fromHex("#3DC89F")),
            ),
          ),
          child: pw.LinearProgressIndicator(
            value: level,
            valueColor: PdfColor.fromHex("#3DC89F"),
            backgroundColor: PdfColors.grey300,
            minHeight: 15,
          ),
        ),
        pw.SizedBox(height: 10),
      ],
    );
  }

  //  Hexagon Shape
  pw.Widget _pdfHexagon(double size, PdfColor color) {
    return pw.CustomPaint(
      size: PdfPoint(size, size),
      painter: (PdfGraphics canvas, PdfPoint sz) {
        final w = sz.x, h = sz.y;
        canvas
          ..moveTo(w * 0.5, 0)
          ..lineTo(w, h * 0.25)
          ..lineTo(w, h * 0.75)
          ..lineTo(w * 0.5, h)
          ..lineTo(0, h * 0.75)
          ..lineTo(0, h * 0.25)
          ..closePath();
        canvas.setFillColor(color);
        canvas.fillPath();
      },
    );
  }

  //  Hexagon with Text
  pw.Widget _pdfHexagonText(String text) {
    return pw.Stack(
      alignment: pw.Alignment.center,
      children: [
        _pdfHexagon(80, PdfColor.fromHex("#3DC89F")), // size change yahan karo
        pw.Padding(
          padding: const pw.EdgeInsets.all(8),
          child: pw.Text(
            text,
            style: pw.TextStyle(
              color: PdfColors.white,
              fontSize: 12,
              fontWeight: pw.FontWeight.bold,
            ),
            textAlign: pw.TextAlign.center,
          ),
        ),
      ],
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

  @override
  Widget build(BuildContext context) {
    var s = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Resume"),
        actions: [
          IconButton(
            icon: const Icon(Icons.print),
            onPressed: () async {
              await Printing.layoutPdf(onLayout: (format) => _generatePdf());
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(20),
          color: Colors.grey[200],
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔹 LEFT PANEL (UI preview of PDF)
              Expanded(
                flex: 4,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Row(
                      children: [
                        ClipPath(
                          clipper: HexagonClipper(),
                          child: Container(
                            width: s.width < 540
                                ? s.width < 385
                                      ? s.width < 247
                                            ? 20
                                            : 50
                                      : 90
                                : 120,
                            height: s.width < 540
                                ? s.width < 385
                                      ? s.width < 247
                                            ? 20
                                            : 50
                                      : 90
                                : 120,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Colors.teal, Color(0xff3BD096)],
                                end: AlignmentGeometry.bottomCenter,
                                begin: AlignmentGeometry.topCenter,
                              ),
                            ),
                            // color: Colors.teal,
                            alignment: Alignment.center,
                            child: const Text(
                              "",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: s.width < 311 ? 5 : 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "JOSHUA LUO",
                              style: TextStyle(
                                fontSize: s.width < 530
                                    ? s.width < 494
                                          ? s.width < 300
                                                ? 10
                                                : 15
                                          : 20
                                    : 24,
                                // s.width < 530
                                // ? s.width < 44
                                // ? 20
                                // : 10
                                // : 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "Graphic Designer",
                              style: TextStyle(
                                fontSize: s.width < 530
                                    ? s.width < 494
                                          ? 6
                                          : 10
                                    : 14,
                                color: Colors.teal,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 40),
                    // About Me
                    Row(
                      children: [
                        Container(
                          height: 15,
                          width: 3,
                          color: Color(0xff3EB8AD),
                        ),
                        SizedBox(width: 5),
                        const Text(
                          "ABOUT ME",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "Hello! I am JOSHUA LUO, a passionate Graphic Designer with a flair for creating visually compelling designs that communicate ideas effectively.\n\n I specialize in branding, digital illustrations, social media graphics, and UI/UX design.With a keen eye for detail and a strong sense of color, typography, and layout.\n\n I enjoy collaborating with clients and teams to bring creative visions to life while keeping user experience at the forefront.I am always exploring new trends and tools in design to stay innovative and deliver modern, high-quality work that stands out.",
                      style: TextStyle(fontSize: 12),
                    ),
                    const SizedBox(height: 20),
                    // Experience
                    Row(
                      children: [
                        Container(
                          height: 15,
                          width: 3,
                          color: Color(0xff3EB8AD),
                        ),
                        SizedBox(width: 5),
                        const Text(
                          "Experience",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Column(
                          children: [
                            Container(
                              height: 10,
                              width: 10,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Color(0xff40B9AE),
                              ),
                            ),
                            Container(
                              height: 60,
                              width: 2,
                              color: Color(0xff40B9AE),
                            ),
                            Container(
                              height: 10,
                              width: 10,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Color(0xff40B9AE),
                              ),
                            ),
                            Container(
                              height: 55,
                              width: 2,
                              color: Color(0xff40B9AE),
                            ),
                            Container(
                              height: 10,
                              width: 10,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Color(0xff40B9AE),
                              ),
                            ),
                            Container(
                              height: 10,
                              width: 2,
                              color: Color(0xff40B9AE),
                            ),
                          ],
                        ),

                        SizedBox(width: 10),
                        Flexible(
                          child: Text(
                            "Freelance Graphic Designer\n (20XX _Present)Creating custom designs for clients worldwide including logos, social media graphics, and branding materials. Delivered projects that improved client engagement and brand visibility.\n\n[Previous Company / Internship] \n(20XX _20XX) Assisted in designing marketing campaigns, brochures, and web graphics. Collaborated with the design team to develop creative solutions for client projects.\n\nTools & Skills: Adobe Photoshop, Illustrator, Figma, Canva, After Effects, Branding, UI/UX Design, Typography, Digital Illustratio",
                            style: TextStyle(
                              fontSize: 12,
                              // fontWeight:FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Container(
                          height: 15,
                          width: 3,
                          color: Color(0xff3EB8AD),
                        ),
                        SizedBox(width: 5),
                        const Text(
                          "INTEREST",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "Video Games, Drawing, Reading, UI/UX",
                      style: const TextStyle(color: Colors.black, fontSize: 12),
                    ),
                  ],
                ),
              ),

              // 🔹 RIGHT PANEL
              Expanded(
                flex: 3,
                child: Padding(
                  padding: EdgeInsets.only(
                    left: s.width < 415 ? 0 : 10,
                    top: 40,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            height: 15,
                            width: 3,
                            color: Color(0xff3EB8AD),
                          ),
                          SizedBox(width: 5),
                          const Text(
                            "Contact ME",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Text(
                            "Mobile: ",
                            style: TextStyle(
                              fontSize: s.width < 391 ? 9 : 12,
                              color: Color(0xff86D0D2),
                            ),
                          ),
                          Text(
                            "+92-300-1234567",
                            style: TextStyle(
                              fontSize: s.width < 391 ? 9 : 12,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Text(
                            "Email: ",
                            style: TextStyle(
                              fontSize: s.width < 391 ? 9 : 12,
                              color: Color(0xff86D0D2),
                            ),
                          ),
                          Text(
                            "demo@gmail.com",
                            style: TextStyle(
                              fontSize: s.width < 391 ? 9 : 12,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Text(
                            "Facebook: ",
                            style: TextStyle(
                              fontSize: s.width < 463 ? 7 : 12,
                              color: Color(0xff86D0D2),
                            ),
                          ),
                          Text(
                            " facebook.com/joshualuo",
                            style: TextStyle(
                              overflow: TextOverflow.fade,
                              fontSize: s.width < 541 ? 9 : 12,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Row(
                        children: [
                          Container(
                            height: 15,
                            width: 3,
                            color: Color(0xff3EB8AD),
                          ),
                          SizedBox(width: 5),
                          const Text(
                            "SKILLS",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 10),
                      SizedBox(height: 15),
                      _build1Skill("Photoshop", 0.8),
                      _build1Skill("Illustrator", 0.6),
                      _build1Skill("Figma", 0.7),
                      _build1Skill("After Effects", 0.5),
                      SizedBox(height: 20),
                      Row(
                        children: [
                          Container(
                            height: 15,
                            width: 3,
                            color: Color(0xff3EB8AD),
                          ),
                          SizedBox(width: 5),
                          const Text(
                            "SKILLS",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 10),
                      Row(children: [SizedBox(width: 37), SizedBox(width: 9)]),

                      Wrap(
                        children: [
                          ClipPath(
                            clipper: HexagonClipper(),
                            child: Container(
                              width: 100,
                              height: 100,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [Colors.teal, Color(0xff3BD096)],
                                  end: AlignmentGeometry.bottomCenter,
                                  begin: AlignmentGeometry.topCenter,
                                ),
                              ),
                              // color: Colors.teal,
                              alignment: Alignment.center,
                              child: const Text(
                                "WEB DESIGN",
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.white,
                                  // fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                          ClipPath(
                            clipper: HexagonClipper(),
                            child: Container(
                              width: 100,
                              height: 100,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [Colors.teal, Color(0xff3BD096)],
                                  end: AlignmentGeometry.bottomCenter,
                                  begin: AlignmentGeometry.topCenter,
                                ),
                              ),
                              // color: Colors.teal,
                              alignment: Alignment.center,
                              child: const Text(
                                "WED DEVELOPER",
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.white,
                                  // fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Wrap(
                        children: [
                          SizedBox(width: s.width < 670 ? 0 : 50),

                          ClipPath(
                            clipper: HexagonClipper(),
                            child: Container(
                              width: 100,
                              height: 100,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [Colors.teal, Color(0xff3BD096)],
                                  end: AlignmentGeometry.bottomCenter,
                                  begin: AlignmentGeometry.topCenter,
                                ),
                              ),
                              // color: Colors.teal,
                              alignment: Alignment.center,
                              child: const Text(
                                "GRAPHIC DESIGN",
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.white,
                                  // fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                          ClipPath(
                            clipper: HexagonClipper(),
                            child: Container(
                              width: 100,
                              height: 100,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [Colors.teal, Color(0xff3BD096)],
                                  end: AlignmentGeometry.bottomCenter,
                                  begin: AlignmentGeometry.topCenter,
                                ),
                              ),
                              // color: Colors.teal,
                              alignment: Alignment.center,
                              child: const Text(
                                "UI\UX",
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.white,
                                  // fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HexagonClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    final w = size.width;
    final h = size.height;

    path.moveTo(w * 0.5, 0);
    path.lineTo(w, h * 0.25);
    path.lineTo(w, h * 0.75);
    path.lineTo(w * 0.5, h);
    path.lineTo(0, h * 0.75);
    path.lineTo(0, h * 0.25);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

Widget _build1Skill(String name, double level) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(name, style: TextStyle(fontSize: 10, color: Color(0xff86D0D2))),
      SizedBox(height: 5),
      Container(
        height: 15,
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: Color(0xff3DC89F)),
            top: BorderSide(color: Color(0xff3DC89F)),
            left: BorderSide(color: Color(0xff3DC89F)),
            right: BorderSide(color: Color(0xff3DC89F)),
          ),
        ),
        child: LinearProgressIndicator(
          value: level,
          color: Color(0xff3BD394),
          backgroundColor: Colors.grey[300],
          minHeight: 15,
        ),
      ),
      SizedBox(height: 10),
    ],
  );
}
