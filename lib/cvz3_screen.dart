import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

const Color kLeftColor = Color(0xffB5A2A4);
const double leftPanelWidth = 200.0;

class Cvz3Screen extends StatefulWidget {
  const Cvz3Screen({super.key});

  @override
  State<Cvz3Screen> createState() => _Cvz3ScreenState();
}

class _Cvz3ScreenState extends State<Cvz3Screen> {
  final String aboutText = '''
Senior Flutter Developer with 6+ years of experience in mobile app development, backend integration, and cloud deployment. Skilled in Flutter, Firebase, CI/CD, and DevOps, with expertise in backend systems and AI solutions. Passionate about building scalable, high-quality applications that drive innovation.
''';

  final List<Map<String, String>> experiences = [
    {
      'role':
          'Full Stack Developer (Flutter + Backend + Deployments) [Promoted]',
      'company': 'SecureHops | www.securehops.com',
      'period': 'Sept 2023 - Jan 2025',
      'details':
          'Developed cross-platform mobile apps using Flutter and Firebase. Integrated and developed backend APIs (Node.js, Laravel, GraphQL). Implemented CI/CD pipelines and cloud deployments (AWS/GCP).',
    },
    {
      'role': 'Team Lead (Flutter + Backend)',
      'company': 'SecureHops',
      'period': 'Jan 2023 - Jan 2025',
      'details':
          'Led team, developed cross-platform apps, integrated backend systems, implemented CI/CD and cloud deployments, mentored junior devs.',
    },
    {
      'role': 'Senior Flutter & Backend Developer',
      'company': 'SecureHops',
      'period': 'July 2022 - Jan 2025',
      'details':
          'Built and maintained scalable mobile apps, integrated backend services, and improved app delivery pipelines.',
    },
    {
      'role': 'Flutter Developer _ Salamgram',

      'period': 'Mar 2019 _ Jan 2025',
      'details':
          'As a Flutter Developer, contributing to the success of Salamly: Muslim Daily App, a comprehensive app for Muslims with 50K+ downloads Developed features for daily prayer days, Quran, and Islamic tools to enhance user engagement.\nPlayed a key role in achieving over 50,000 downloads through optimized performance and user-focused updates.',
    },
  ];
  final List<Map<String, String>> experiences2 = [
    {
      'role': 'CTO & Flutter Developer _ Harry Chat',

      'period': 'Dec 2024 _ Present',
      'details':
          'Currently working as a CTO & Senior Flutter Developer for an Islamic App, Wordbook, with over 10,000 downloads.'
          'Designed and developed core features using Flutter and APIs, improving 70% workflows and boosting user retention.'
          'Helped deliver a spiritually enriching experience with engaging and innovative features.'
          'Achieved 10K+ downloads through robust performance, user engagement, and continuous updates.',
    },
    {
      'role': 'CTO & FlutterFlow Developer _ Griot Contents',

      'period': 'Jan 2024 _ Present',
      'details':
          'Developed an eBook app for users to buy and sell eBooks online.'
          'Implemented secure authentication, payment integration, and digital library management.'
          'Enabled easy upload, search, and purchase of eBooks with a smooth user experience.'
          'Built complete FlutterFlow-based solution to support growing user and content needs.',
    },
    {
      'role': 'CTO & Flutter Developer _ IQRA Quran App',

      'period': 'Jan 2024 _ Present',
      'details':
          'Led the development of the IQRA Quran App, providing offline access to the Holy Quran.'
          'Designed the technical strategy and architecture to ensure scalability, security, and smooth user experience.'
          'Focused on enriching spiritual engagement with interactive features of Surahs and Juz.'
          'Built and deploy',
    },
    {
      'role': 'CTO & Flutter Developer _ CRO App',

      'period': 'Jan 2024 _Present',
      'details':
          'Developed a Flutter mobile app for students to find jobs.'
          'Built Flutter web panels for employers to post jobs and admins to manage features.'
          'Managed the end-to-end deployment of the platform.',
    },
    {
      'role': 'Flutter Developer _ Fiverr | Upwork',

      'period': 'April 2020 _ Sept 2022',
      'details':
          'Worked as a Freelance Flutter Developer on Fiverr, Upwork delivering high-quality Flutter and backend solutions.'
          'Completed 5 strong projects with a focus on mobile apps, APIs, and scalable backend systems.'
          'Maintained a strong reputation through timely delivery, attention to detail, and excellent client communication.'
          'Helped clients achieve their goals with tailored, innovative solutions.',
    },
    {
      'role': 'Flutter Developer _ Self',

      'period': 'Sept 2024 _ Dec 2024',
      'details':
          'Delivered high-quality solutions with strong technical expertise, ensuring tasks of any size were completed efficiently.'
          'Applied leadership skills to manage projects holistically and drive team success.'
          'Recognized proactively by suggesting innovative ideas beyond assigned tasks.'
          'Contributed as a reliable asset to teams and projects in Flutter/FlutterFlow development.',
    },
    {
      'role': 'Flutter Developer _ WeQed',

      'period': 'Dec 2024 _ Present',
      'details':
          'Developed and launched an app with 5K+ downloads and a 12+ content rating.'
          'Built a performing learning app to sign up and earn by sharing their knowledge and skills.'
          'Developed features such as user sign-in, rewards system, and teacher/student dashboards.'
          'Designed solutions to help users solve problems efficiently and gain the right direction.',
    },
  ];

  final List<Map<String, String>> education = [
    {
      'title': 'Bachelors in Information Technology',
      'institution': 'University of Punjab Lahore',
      'years': '2019 - 2023',
    },
    {
      'title': 'F.Sc Pre-Engineering',
      'institution': 'Islamia College, Lahore',
      'years': '2016 - 2019',
    },
    {
      'title': 'Matric',
      'institution': 'Islamia High School, Lahore',
      'years': '2014 - 2016',
    },
  ];

  final List<String> coreSkills = [
    'Flutter & Dart - Cross-Platform Development',
    'Firebase Suite - Auth, Firestore, Storage',
    'Backend Development - Node.js, Laravel, GraphQL',
    'State Management - Provider, Riverpod, BLoC, GetX',
  ];

  final List<Map<String, String>> projects = [
    {
      'title': 'Sendsorta',
      'tag': 'Mobile Application',
      'desc': 'Personalized guidance app with 24/7 support and case resources.',
    },
    {
      'title': 'Griot Connects',
      'tag': 'Mobile Application',
      'desc': 'Social marketplace for sellers and buyers with secure checkout.',
    },
    {
      'title': 'CircleUp',
      'tag': 'Mobile Application',
      'desc': 'Platform to create events and connect local businesses.',
    },
    {
      'title': 'InstaCalm Anxiety',
      'tag': 'Mobile Application',
      'desc': 'Anxiety therapy helper with relaxation sessions and content.',
    },
    {
      'title': 'BargainEx',
      'tag': 'Mobile Application',
      'desc': 'E-commerce platform for buying and selling categories.',
    },
    {
      'title': 'Salamy',
      'tag': 'Mobile Application',
      'desc': 'Islamic daily prayer and Quran app.',
    },
    {
      'title': 'Ping',
      'tag': 'Mobile Application',
      'desc': 'Proximity-based social app connecting nearby contacts.',
    },
    {
      'title': 'Globe',
      'tag': 'Website + Backend',
      'desc': 'Interactive website with unique user interaction visuals.',
    },
    {
      'title': 'Certainlini',
      'tag': 'Website + Backend',
      'desc': 'Platform for building compliance and certification workflows.',
    },
    {
      'title': 'Fittechn',
      'tag': 'Complete Flutter App',
      'desc':
          'Fittechn provides Arabic and Spanish speakers a fitness-oriented application focusing on daily workouts, calorie tracking, and nutrition. Developed entirely with a focus on Spanish-language users.',
    },
    {
      'title': 'AirMoneRestaurant',
      'tag': 'Complete Flutter Application',
      'desc':
          'AirMoneRestaurant app is a specialized application catering to a specific restaurants ordering and delivery system, along with an authentic point-based membership reward system.',
    },
    {
      'title': 'IQRA Quran App',
      'tag': 'Complete Flutter Application',
      'desc':
          'IQRA is a Quran app offering features like Quranic content, prayer times, daily Duas, and an offline reading mode. Designed for Muslims seeking Quranic guidance and Islamic practices.',
    },
    {
      'title': 'Reverse Disease',
      'tag': 'FlutterFlow Application',
      'desc':
          'Reverse Disease is a health tracking app that monitors fatigue, sugar, weight, and nutrition, providing a comprehensive tool for users aiming to improve their health and lifestyle.',
    },
  ];
  final List<Map<String, String>> projects2 = [
    {
      'title': 'Amici',
      'tag': 'Complete Flutter App',
      'desc':
          'Amici App is designed to streamline the process of booking a chef for entire events and gatherings.',
    },
    {
      'title': 'United Proposal',
      'tag': 'FlutterFlow Application',
      'desc':
          'United Proposal is a matrimonial matching platform facilitating the search for suitable life partners through detailed algorithms and AI-based compatibility results. ',
    },

    {
      'title': 'MyCash',
      'tag': 'Complete Flutter App',
      'desc':
          'MyCash App is a home-run application designed to provide easy and transparent record-keeping for small business owners and individuals. ',
    },
    {
      'title': 'Flavourz Restaurant',
      'tag': 'Complete Flutter App',
      'desc':
          'Flavourz is a dedicated food application tailored for a specific restaurant, implementing ordering and specialized platform for customers to place orders. ',
    },
    {
      'title': 'Tritt',
      'tag': 'Complete Flutter App',
      'desc':
          ' Tritt is a FlutterApp now resembling TrueCaller, with features such as SMS blocking, number searching',
    },
    {
      'title': 'LockSmith Guru',
      'tag': 'Complete Flutter App',
      'desc':
          'Locksmith Guru is a specialized app designed for resolving various types of lockouts and guiding customers to the nearest locksmith. ',
    },
    {
      'title': 'EkCabFare',
      'tag': 'Complete Flutter App',
      'desc':
          'EkCabFare displays and compares fares between Uber, Careem, and Ola cabs, allowing users to select the best option based on mileage, ',
    },
    {
      'title': 'Muttaqi Quran App',
      'tag': 'Complete Flutter App',
      'desc':
          'Muttaqi Quran App is a digital Quran application serving a larger and growing Muslim community. ',
    },
    {
      'title': 'Bissi Player',
      'tag': 'Complete Flutter App',
      'desc':
          'Bissi Player is an AI-driven streaming app that allows users to watch movies and music videos through Flutter-based smooth integration.',
    },
    {
      'title': 'Kamacee',
      'tag': 'Complete Flutter App',
      'desc':
          'Kamacee is a local African online marketplace app, inspired by platforms like Amazon and Jumia. It provides multi-vendor shopping, delivery status tracking.',
    },
    {
      'title': 'WirdBook',
      'tag': 'Complete Flutter App',
      'desc':
          'The WirdBook is a spiritual guide for all-day litanies rooted in Prophetic traditions. Designed by Sufi tech engineers, it serves as an all-in-one platform for learning.',
    },
    {
      'title': 'WeTeachs',
      'tag': 'Complete Flutter Application',
      'desc':
          'Learn and earn by sharing your knowledge_any skill you learned could help others! The WeTeachs app allows users to teach, learn, and earn in one platform.',
    },
  ];

  final List<String> references = [
    'Melissa Leeds _ melissagoldcoast.com | 732-219-0199',
    'George Kenny _ gkenny@att.com | 888-977-0923',
  ];

  // ---------------------- PDF generator ----------------------
  Future<Uint8List> _generatePdf(PdfPageFormat format) async {
    final doc = pw.Document();
    final bytes = (await rootBundle.load('images/rs.png')).buffer.asUint8List();
    final pw.MemoryImage profileImage = pw.MemoryImage(bytes);

    // Left panel widget
    pw.Widget leftPanel({required bool showImage, required bool showInfo}) {
      return pw.Container(
        width: 190,
        color: PdfColor.fromInt(0xffB5A2A4),
        padding: const pw.EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        child: pw.Column(
          mainAxisAlignment: pw.MainAxisAlignment.start,
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.SizedBox(height: 25),
            if (showImage)
              pw.Container(
                width: 150,
                height: 170,
                decoration: pw.BoxDecoration(
                  shape: pw.BoxShape.circle,
                  image: pw.DecorationImage(
                    image: profileImage,
                    fit: pw.BoxFit.cover,
                  ),
                ),
              ),
            if (showImage) pw.SizedBox(height: 30),
            if (showInfo) ...[
              pw.Text(
                'PROFILE',
                style: pw.TextStyle(
                  fontSize: 14,
                  color: PdfColors.white,
                  font: pw.Font.helveticaBold(),
                  fontWeight: pw.FontWeight.bold,
                ),
              ),

              pw.SizedBox(height: 15),
              pw.Text(
                'Senior Flutter Developer  in mobile app development',
                style: pw.TextStyle(fontSize: 11, color: PdfColors.white),
              ),
              pw.SizedBox(height: 9),

              pw.Text(
                'Skilled in Flutter, Firebase, with expertise in backend systems solutions.',
                style: pw.TextStyle(fontSize: 11, color: PdfColors.white),
              ),

              pw.SizedBox(height: 42),
              pw.Text(
                'CONTACT ME',
                style: pw.TextStyle(
                  font: pw.Font.helveticaBold(),
                  fontSize: 14,
                  color: PdfColors.white,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),

              pw.SizedBox(height: 9),
              pw.Text(
                'PHONE:+92 308 4695012',
                style: pw.TextStyle(fontSize: 9, color: PdfColors.white),
              ),

              pw.SizedBox(height: 9),
              pw.Row(
                children: [
                  pw.Text(
                    'LINKEDIN: ',
                    style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
                  ),

                  pw.Text(
                    'arham-sarwar-a1b56b176 ',
                    style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
                  ),
                ],
              ),
              pw.SizedBox(height: 9),

              // pw.SizedBox(height: 8),
              pw.Text(
                'EMAIL:arham.sarwar786@gmail.com',
                style: pw.TextStyle(fontSize: 9, color: PdfColors.white),
              ),
            ],
          ],
        ),
      );
    }

    // --- PAGE 1: Attach header container to left panel ---
    doc.addPage(
      pw.Page(
        pageFormat: format,
        margin: const pw.EdgeInsets.all(20),
        build: (context) {
          return pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              leftPanel(showImage: true, showInfo: true),
              pw.Expanded(
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    // attached top container
                    pw.Container(
                      height: 200,
                      width: double.infinity,
                      color: PdfColor.fromHex('#D9CFCE'),
                      padding: const pw.EdgeInsets.all(20),
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.SizedBox(height: 50),
                          pw.Text(
                            'ARHAM ',
                            style: pw.TextStyle(
                              fontSize: 37,
                              font: pw.Font.helveticaBold(),
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),
                          pw.Text(
                            'SARWAR',
                            style: pw.TextStyle(
                              font: pw.Font.helveticaBold(),
                              fontSize: 37,
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),
                          pw.SizedBox(height: 5),
                          pw.Text(
                            'Senior Flutter Developer ',
                            style: pw.TextStyle(
                              fontSize: 12,
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    pw.SizedBox(height: 14),
                    pw.Padding(
                      padding: const pw.EdgeInsets.only(left: 20),
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.SizedBox(height: 20),
                          pw.Text(
                            'EDUCATION',
                            style: pw.TextStyle(
                              font: pw.Font.helveticaBold(),
                              fontSize: 17,
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),
                          pw.SizedBox(height: 10),
                          for (var ed in education)
                            pw.Padding(
                              padding: const pw.EdgeInsets.only(top: 6),
                              child: pw.Column(
                                crossAxisAlignment: pw.CrossAxisAlignment.start,
                                children: [
                                  pw.Text(
                                    ed['title'] ?? '',
                                    style: pw.TextStyle(
                                      font: pw.Font.helveticaBold(),
                                      fontWeight: pw.FontWeight.bold,
                                      fontSize: 13,
                                    ),
                                  ),
                                  pw.SizedBox(height: 3),
                                  pw.Text(
                                    '${ed['institution']}',
                                    style: pw.TextStyle(
                                      fontSize: 10,
                                      font: pw.Font.helvetica(),
                                      fontWeight: pw.FontWeight.bold,
                                    ),
                                  ),
                                  pw.SizedBox(height: 3),
                                  pw.Text(
                                    ed['years'] ?? '',
                                    style: pw.TextStyle(
                                      fontSize: 10,
                                      font: pw.Font.helvetica(),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          pw.SizedBox(height: 20),
                          pw.Text(
                            'Experience',
                            style: pw.TextStyle(
                              font: pw.Font.helveticaBold(),
                              fontSize: 17,
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),
                          for (var e in experiences)
                            pw.Padding(
                              padding: const pw.EdgeInsets.only(top: 8),
                              child: pw.Column(
                                crossAxisAlignment: pw.CrossAxisAlignment.start,
                                children: [
                                  pw.Text(
                                    e['role'] ?? '',
                                    style: pw.TextStyle(
                                      font: pw.Font.helveticaBold(),
                                      fontWeight: pw.FontWeight.bold,
                                      fontSize: 11,
                                    ),
                                  ),
                                  pw.Text(
                                    '${e['period']}',
                                    style: pw.TextStyle(
                                      fontSize: 10,
                                      font: pw.Font.helvetica(),
                                    ),
                                  ),
                                  pw.Text(
                                    e['details'] ?? '',
                                    style: pw.TextStyle(
                                      fontSize: 10,
                                      font: pw.Font.helvetica(),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );

    // --- Remaining pages unchanged ---
    pw.Widget blankLeftPanel = leftPanel(showImage: false, showInfo: false);

    doc.addPage(
      pw.Page(
        pageFormat: format,
        margin: const pw.EdgeInsets.all(20),
        build: (context) {
          return pw.Row(
            children: [
              blankLeftPanel,
              pw.SizedBox(width: 13),
              pw.Expanded(
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    for (var e in experiences2)
                      pw.Padding(
                        padding: const pw.EdgeInsets.only(top: 6),
                        child: pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(
                              e['role'] ?? '',
                              style: pw.TextStyle(
                                font: pw.Font.helveticaBold(),
                                fontWeight: pw.FontWeight.bold,
                                fontSize: 11,
                              ),
                            ),
                            pw.SizedBox(height: 3),
                            pw.Text(
                              '${e['period']}',
                              style: pw.TextStyle(
                                fontSize: 10,
                                font: pw.Font.helvetica(),
                              ),
                            ),
                            pw.SizedBox(height: 3),
                            pw.Text(
                              e['details'] ?? '',
                              style: pw.TextStyle(
                                fontSize: 10,
                                font: pw.Font.helvetica(),
                              ),
                            ),
                          ],
                        ),
                      ),

                    pw.SizedBox(height: 20),
                    pw.Text(
                      'Skills',
                      style: pw.TextStyle(
                        font: pw.Font.helveticaBold(),
                        fontSize: 17,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.SizedBox(height: 10),
                    for (var s in coreSkills)
                      pw.Padding(
                        padding: const pw.EdgeInsets.only(top: 4),
                        child: pw.Text(
                          '$s',
                          style: pw.TextStyle(
                            fontSize: 9,
                            font: pw.Font.helvetica(),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );

    doc.addPage(
      pw.Page(
        pageFormat: format,
        margin: const pw.EdgeInsets.all(20),
        build: (context) {
          return pw.Row(
            children: [
              blankLeftPanel,
              pw.SizedBox(width: 13),
              pw.Expanded(
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      'Projects',
                      style: pw.TextStyle(
                        font: pw.Font.helveticaBold(),
                        fontSize: 17,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    for (var p in projects)
                      pw.Padding(
                        padding: const pw.EdgeInsets.only(top: 6),
                        child: pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(
                              p['title'] ?? '',
                              style: pw.TextStyle(
                                font: pw.Font.helveticaBold(),
                                fontWeight: pw.FontWeight.bold,
                                fontSize: 11,
                              ),
                            ),
                            pw.SizedBox(height: 3),

                            pw.Text(
                              '${p['tag']}',
                              style: pw.TextStyle(
                                fontSize: 8,
                                font: pw.Font.helvetica(),
                                fontWeight: pw.FontWeight.bold,
                              ),
                            ),
                            pw.SizedBox(height: 3),
                            pw.Text(
                              p['desc'] ?? '',
                              style: pw.TextStyle(
                                fontSize: 10,
                                font: pw.Font.helvetica(),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );

    doc.addPage(
      pw.Page(
        pageFormat: format,
        margin: const pw.EdgeInsets.all(20),
        build: (context) {
          return pw.Row(
            children: [
              blankLeftPanel,
              pw.SizedBox(width: 13),
              pw.Expanded(
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    for (var P in projects2)
                      pw.Padding(
                        padding: const pw.EdgeInsets.only(top: 6),
                        child: pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(
                              P['title'] ?? '',
                              style: pw.TextStyle(
                                font: pw.Font.helveticaBold(),
                                fontWeight: pw.FontWeight.bold,
                                fontSize: 11,
                              ),
                            ),
                            pw.SizedBox(height: 3),

                            pw.Text(
                              '${P['tag']}',
                              style: pw.TextStyle(
                                fontSize: 8,
                                font: pw.Font.helvetica(),
                                fontWeight: pw.FontWeight.bold,
                              ),
                            ),
                            pw.SizedBox(height: 3),
                            pw.Text(
                              P['desc'] ?? '',
                              style: pw.TextStyle(
                                fontSize: 10,
                                font: pw.Font.helvetica(),
                              ),
                            ),
                          ],
                        ),
                      ),
                    pw.SizedBox(height: 20),
                    pw.Text(
                      'References',
                      style: pw.TextStyle(
                        font: pw.Font.helveticaBold(),
                        fontSize: 17,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.SizedBox(height: 5),
                    for (var r in references)
                      pw.Padding(
                        padding: const pw.EdgeInsets.only(top: 4),
                        child: pw.Text(
                          '$r',
                          style: pw.TextStyle(
                            fontSize: 10,
                            font: pw.Font.helvetica(),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
    doc.addPage(
      pw.Page(
        pageFormat: format,
        margin: const pw.EdgeInsets.all(20),
        build: (context) {
          return pw.Row(
            children: [
              blankLeftPanel,
              pw.SizedBox(width: 13),
              pw.Expanded(
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                   
                    pw.SizedBox(height: 5),
                    for (var r in references)
                      pw.Padding(
                        padding: const pw.EdgeInsets.only(top: 4),
                        child: pw.Text(
                          '$r',
                          style: pw.TextStyle(
                            fontSize: 10,
                            font: pw.Font.helvetica(),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );

    return doc.save();
  }

  Future<void> _onPrintPressed() async {
    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => _generatePdf(format),
    );
  }

  // ---------------------- UI ----------------------
  Widget _leftPanelUI() {
    return Container(
      width: leftPanelWidth,
      color: kLeftColor,
      padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 16),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 46,
            backgroundImage: AssetImage('images/rs.png'),
          ),
          const SizedBox(height: 12),
          const Text(
            'ARHAM SARWAR',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Senior Flutter Developer',
            style: TextStyle(color: Colors.white70),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          const Divider(color: Colors.white24),
          const SizedBox(height: 8),
          const Text(
            'Mobile: +92 308 4695012',
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 4),
          const Text(
            'Email: arham.sarwar786@gmail.com',
            style: TextStyle(color: Colors.white70),
          ),
          const Spacer(),
          const Text(
            'Available for freelance & full-time',
            style: TextStyle(color: Colors.white70, fontSize: 12),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _rightContentUI() {
    return Expanded(
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                color: const Color(0xffEDEAEA),
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'ARHAM SARWAR',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Senior Flutter Developer (Backend + AI + Deployment)',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'PROFILE',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Text(aboutText),
              const SizedBox(height: 14),
              const Text(
                'EMPLOYMENT HISTORY',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              for (var e in experiences)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        e['role'] ?? '',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        '${e['company']} • ${e['period']}',
                        style: const TextStyle(color: Colors.black54),
                      ),
                      Text(e['details'] ?? ''),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CV - Arham Sarwar'),
        backgroundColor: kLeftColor,
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
              ),
              onPressed: _onPrintPressed,
              child: const Text('PRINT'),
            ),
          ),
        ],
      ),
      body: Row(children: [_leftPanelUI(), _rightContentUI()]),
    );
  }
}
