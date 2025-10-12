import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class ResumeMultiPageScreen extends StatefulWidget {
  const ResumeMultiPageScreen({super.key});

  @override
  State<ResumeMultiPageScreen> createState() => _ResumeMultiPageScreenState();
}

class _ResumeMultiPageScreenState extends State<ResumeMultiPageScreen> {
  Future<Uint8List> _generatePdf(final PdfPageFormat format) async {
    final pdf = pw.Document();

    final profileImage = (await rootBundle.load(
      'images/rs.png',
    )).buffer.asUint8List();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(20),
        build: (context) => [
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // Left side - Main content
              pw.Expanded(
                flex: 3,
                child: pw.Padding(
                  padding: const pw.EdgeInsets.only(right: 20),
                  child: _buildLeft(profileImage),
                ),
              ),
              // Right side - Sidebar
              pw.Container(
                width: 150,
                color: PdfColor.fromHex('#0C2742'),
                padding: const pw.EdgeInsets.all(12),
                child: _buildRight(),
              ),
            ],
          ),
        ],
      ),
    );

    return pdf.save();
  }

  // LEFT SIDE
  pw.Widget _buildLeft(Uint8List profileImage) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        // Header
        pw.Row(
          children: [
            pw.Container(
              width: 60,
              height: 60,
              decoration: pw.BoxDecoration(
                shape: pw.BoxShape.circle,
                image: pw.DecorationImage(
                  image: pw.MemoryImage(profileImage),
                  fit: pw.BoxFit.cover,
                ),
              ),
            ),
            pw.SizedBox(width: 12),
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  'Sabastian Fantastic',
                  style: pw.TextStyle(
                    fontSize: 18,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.Text(
                  'Portfolio Seller | IBM Watson Customer',
                  style: pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
                ),
              ],
            ),
          ],
        ),
        pw.SizedBox(height: 12),

        pw.Text(
          'Technology, data and account management come together to form the essence of my professional life. '
          'I have worked with many companies over the years to help them scale and succeed.',
          style: const pw.TextStyle(fontSize: 10),
        ),

        pw.SizedBox(height: 12),
        _divider(),
        _sectionTitle('SKILLS & STRENGTHS'),

        _bulletRow([
          'Java',
          'Business Analytics',
          'Tableau',
          'Data Visualization',
          'Digital Marketing',
          'Photoshop',
        ]),

        pw.SizedBox(height: 10),
        _divider(),
        _sectionTitle('EXPERIENCE'),

        _experience(
          'Account Executive | Watson Supply Chain',
          'Atlanta, USA',
          'Jan 2018 - Apr 2020',
          'Planned, structured, and implemented a new marketing program at IBM. Led a team of 12 account managers.',
        ),
        _experience(
          'Founder | CEO - MACROSFT IT NETWORKS',
          'Lahore, Pakistan',
          'Mar 2006 - Aug 2011',
          'Led performance marketing, business acquisition, and team development functions.',
        ),
        _experience(
          'Partner | TIFTO',
          'Atlanta, Georgia',
          'Jul 2011 - Dec 2017',
          'Founded and managed company expansion into 3 regions. Led 40 employees in business strategy.',
        ),

        pw.SizedBox(height: 10),
        _divider(),
        _sectionTitle('PROJECTS'),

        _bulletText('Glass Aurora Chat UI (Flutter Web)'),
        _bulletText('CV Builder App using PDF Package'),
        _bulletText('Portfolio Website with Dark Theme'),

        pw.SizedBox(height: 10),
        _divider(),
        _sectionTitle('ACHIEVEMENTS'),

        _bulletText('Award for Excellence (2019, IBM)'),
        _bulletText('Top Performer Award (2021)'),

        pw.SizedBox(height: 10),
        _divider(),
        _sectionTitle('INTERESTS'),

        _bulletText('Reading, Running, Surfing'),
      ],
    );
  }

  // RIGHT SIDE (Sidebar)
  pw.Widget _buildRight() {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _sideTitle('CONTACT INFO'),
        _sideText('Atlanta GA, USA'),
        _sideText('sabafant@gmail.com'),
        _sideText('linkedin.com/saba'),
        _sideText('+82-837-5930'),
        pw.SizedBox(height: 15),

        _sideTitle('EDUCATION'),
        _sideText('Georgia State University\nBA in Business (2012)'),
        _sideText('Georgia Tech University\nMBA (2015)'),
        pw.SizedBox(height: 15),

        _sideTitle('CERTIFICATIONS'),
        _sideText('Google Analytics Certified'),
        _sideText('Business Data Analysis'),
        pw.SizedBox(height: 15),

        _sideTitle('LANGUAGES'),
        _sideText('English - Native'),
        _sideText('Urdu - Fluent'),
        _sideText('French - Beginner'),
        pw.SizedBox(height: 15),

        _sideTitle('HOBBIES'),
        _sideText('Reading\nRunning\nSurfing'),
      ],
    );
  }

  // ---------------- Helper Widgets ----------------

  pw.Widget _sectionTitle(String title) => pw.Padding(
    padding: const pw.EdgeInsets.only(top: 8, bottom: 4),
    child: pw.Text(
      title,
      style: pw.TextStyle(
        fontWeight: pw.FontWeight.bold,
        fontSize: 14,
        color: PdfColor.fromHex('#0C2742'),
      ),
    ),
  );

  pw.Widget _bulletRow(List<String> items) => pw.Wrap(
    spacing: 8,
    runSpacing: 4,
    children: items
        .map((e) => pw.Text('• $e', style: const pw.TextStyle(fontSize: 10)))
        .toList(),
  );

  pw.Widget _experience(
    String title,
    String location,
    String date,
    String desc,
  ) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 8),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            title,
            style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 11),
          ),
          pw.Text(
            '$location | $date',
            style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
          ),
          pw.Text(desc, style: const pw.TextStyle(fontSize: 9)),
        ],
      ),
    );
  }

  pw.Widget _bulletText(String text) =>
      pw.Text('• $text', style: const pw.TextStyle(fontSize: 10));

  pw.Widget _divider() => pw.Container(
    height: 1,
    color: PdfColors.grey400,
    margin: const pw.EdgeInsets.symmetric(vertical: 6),
  );

  pw.Widget _sideTitle(String text) => pw.Padding(
    padding: const pw.EdgeInsets.only(bottom: 4),
    child: pw.Text(
      text,
      style: pw.TextStyle(
        color: PdfColors.white,
        fontWeight: pw.FontWeight.bold,
        fontSize: 11,
      ),
    ),
  );

  pw.Widget _sideText(String text) => pw.Text(
    text,
    style: const pw.TextStyle(color: PdfColors.white, fontSize: 9),
  );

  // ---------------- UI (Preview in Flutter App) ----------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Resume Multi-Page'),
        actions: [
          IconButton(
            icon: const Icon(Icons.print),
            onPressed: () async {
              await Printing.layoutPdf(onLayout: _generatePdf);
            },
          ),
        ],
      ),
      body: const Center(child: Text('Tap print icon to generate PDF')),
    );
  }
}
