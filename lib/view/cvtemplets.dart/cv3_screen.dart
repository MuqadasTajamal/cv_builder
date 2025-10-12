import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class Cv3Screen extends StatelessWidget {
  const Cv3Screen({super.key});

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

  Widget _buildResumeUI() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Header
        Row(
          children: [
            Container(
              child: Image.asset(
                "images/rs.png",
                width: 90,
                height: 90,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 90),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "ARHAM SARWAR",
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text("+91 22 5555 3345", style: TextStyle(fontSize: 12)),
                  Text(
                    "arhamsarwar@786gmail.com",
                    style: TextStyle(fontSize: 12),
                  ),
                  Text(
                    "Linkedin/arham-sarwar-a1b56b176",
                    style: TextStyle(fontSize: 12),
                  ),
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
          "Senior Flutter Developer with 6+ years of experience in mobile app development, backend integration, and cloud deployment. Skilled in Flutter, Firebase, CI/CD, and DevOps, with expertise in backend systems and Al solutions. Passionate about building scalable, high-quality applications that drive innovation.",
        ),
        _section(
          "EDUCATION",
          "Bachelors in Information Technology\nUniversity of Punjab Lahore\n2019-2023g\n\n"
              "Fs.c Pre-Engineering\nIslamia College, Lahore\n2016-2019\n\n"
              "Matric\nIslamia High School, Lahore\n2014-2016",
        ),

        _section(
          "EXPERIENCE",
          "RETAIL SALES ASSOCIATE, 02/2021 - Current\nZARA, New Delhi, India\n• Increased monthly sales 10% by effectively upselling and cross-selling products.\n• Prevented store losses by leveraging awareness and attention to detail.\n• Processed sales transactions and maintained accurate drawers.\n\n"
              "BARISTA, 05/2021 - 02/2021\nDunkin, Donuts, New Delhi, India\n• Upsold seasonal menu items, boosting average store sales by ₹1500 weekly.\n• Educated coworkers on specialty drinks preparation and inspired confidence.\n• Educated customers on fair-trade and sustainable coffee purchasing benefits.\n\n"
              "CASHIER, 07/2017 _ 02/2019\nBurger King, New Delhi, India\n• Answered customer questions accurately and promptly.\n• Maintained current knowledge of store offerings and promotions.\n• Monitored self-checkout systems and provided assistance.\n\n"
              "Flutter Developer\nTYDIUP LIMITED\nApril 2024 - Sept 2025\n•Designed and developed a mobile app to connect customers with on-demand cleaning services across the UK.\n• Implemented user-friendly booking, scheduling, and service management features.\n• Built secure payment and customer profile modules to streamline the service process.\n\n"
              "Flutter Developer\nSalamgram.inc\nMar 2019-Jan 2025\n•As a Flutter Developer, Contributing to the success of Salamly: Muslim Daily App a comprehensive app for\n•Muslimes with 50K + download\n•Developed features for daily daily prayers, Quran and Islamic tools to enhance user engagement\n•Played a key role in achieving over 50,000 downloads through optimized performance and user-focused updates\n\n"
              "Flutter Developer\nFiverr | Upwork\nApril 2020 - Sept 2022\n• Worked as a Freelance Flutter Developer on Fiverr, Upwork delivering high quality flutter and backend solutions.\n• Completed diverse projects with a focus on mobile apps, APIs, and scalable backend systems\n• Maintained a Strong reputation through timely delivery, attention to detail, and excellent client communication\nHelped clients achieve their goals with tailored, innovative solutions\n\n"
              "Flutter Developer\nSendsorta\nSept 2024- Dec 2024\n•Delivered high-quality solutions with strong technical expertise, ensuring tasks of any size were completed\nefficiently.\n•Applied leadership skills to manage projects holistically and drive team success.\n•Contributed proactively by suggesting innovative ideas beyond assigned tickets.\n•Recognized for being a reliable asset to teams and projects in Flutter/FlutterFlow development.\n\n"
              "Flutter Developer\nWeTeach\nDec 2024 - Present\n•Developed and launched an app with 5K+ downloads and a 12+ content rating.\n• Built a platform enabling users to sign up and earn by sharing their knowledge and skills.\n•Integrated features for learners to hire experts for quick professional guidance.\n•Designed solutions that help users solve problems efficiently and gain the right direction.\n\n"
              "CTO & Flutter Developer\nHarry Clark\n•Currently working as a CTO & Senior Flutter Developer for an Islamic App, Wirdbook, with over 10,000 downloads\n• Built and maintained core features using Flutter and APIs, improving load times 70% and boosting user retension\n•Fouced on delivering a spiritually enriching experience with design and innovative features\n•Achieved 10K+ downloads through robust performance, user engagement and continuous updates\n\n"
              "CTO & FlutterFlow Developer\nGriot Connects\n•Developed a mobile app for users to buy and sell eBooks online.\n•Implemented secure authentication, payment integration, and digital library management.\n•Enabled easy upload, search, and purchase of eBooks with a smooth user experience.\n•Built a scalable FlutterFlow-based solution to support growing user and content needs.\n\n"
              "CTO & Flutter Developer\nIQRA QURAN APP\n•Led the development of the IQRA Quran App, providing offline access to the Holy Quran.\n•Directed the technical strategy and architecture to ensure scalability, security, and smooth user experience.\n•Focused on ease of use, designing an intuitive interface for seamless navigation of Surahs and Juz.\n•Oversaw end-to-end development, ensuring the app met high performance and accessibility standards.\n\n"
              "CTO & Flutter Developer\nJoinCircleUp\n• Developed a Flutter mobile app for students to find jobs.\n•Built Flutter web panels for employers to post jobs and admins to manage features.\n• Managed the end-to-end development and deployment of the platform.\n\n"
              "Senior Flutter & Backend Developer\nOnPlo\n•Built a secure all-in-one platform with chat, storage, jobs, accounts, and payments.\n•Developed the Flutter mobile app and NestJS backend for scalability and security.\n•Delivered a unified digital solution under one roof.\n\n"
              "Senior Flutter Developer\nOnPlo\n•Developed the Umazing eCommerce app with seamless product browsing and purchasing features.\n•Built a scalable Flutter solution ensuring smooth UI/UXand secure transactions.\n•Contributed to the end-to-end development and deployment of the app.\n\n",
        ),

        _section(
          "PROJECT",
          "Sendsorta\nComplete Functional App Flutter Flow Firebase RestAPIs Custom Widgest SENDSORTA is a dedicated parent-carer app that provides personalized guidance, 24/7 support, and expert-led resources for raising children with special needs. It empowers families with tools to manage education, care, and development in an accessible and holistic way.\n\n"
              "Griot Connects\nComplete Functional App\nFlutterFlow Firebase RestAPIs Provider Griot Connects is an online platform to sell and purchase eBooks with ease, bringing authors and readers together in one place. It empowers storytellers to share their works globally while while giving readers instant access to meaningful digital content.\n\n"
              "CircleUp\nComplete Functional App\nThe JOBs platform connects students with employment opportunities while enabling employers to post jobs easily. Built with Flutter, it features a mobile app for students and a web-based panel for employees and admins with full control and management\n\n"
              "OnFekwa\nComplete Functional App\nFlutter Firebase Third Porty APIs Firebase Functions A seamless platform to purchase eSIMs online and use them worldwide without the hassle of physical SIM cards. It offers instant connectivity, globalcoverage, and easy activation for travelers and professionals.\n\n"
              "Yobbalema\nComplete Functional App\nlonic Firebase RestAPIs\nMVVM\nYobbalema is an online driving app that connects customers with drivers for convenient rides. I worked as an lonic Developer (Capacitor), focusing on fixing critical issues and ensuring smooth functionality. The app is available on both Android and iOS platforms.\n\n"
              "Mutaqi Quran App\nComplete Functional App\nReact Native Firebase\nMVC\nMutaqi Quran App is a digital Quran application serving a large and growing community of users. It provides easy access to the Holy Quran with features that enhance the reading and learning experience. \n\n"
              "Kamaee\nComplete Functional App React Native Provider RestAPIs Kamaee is a local Pakistani online marketplace app, inspired by platforms like Fiverr, where users can offer and hire services. It enables freelancers and clients to connect easily within the local ecosystem. I worked in React Native to manage and implement the business logic of the application.\n\n"
              "InstaCalm Anxiety\nFlow Setup + Payments\nFlutter Firebase PDFS\nIn App Purchase Music Player InstaCalm Anxiety Treatment app, developed by a top U.S. anxiety therapist, employs 30+ \n\n"
              "Funky\nFull Stack (Frontend+Backend)\nFlutter Firebase RestAPIs\nGetx Video Players Stripe Funky is a multifaceted social media application offering modes for creators, kids, and advertisers to engage and earn\n\n"
              "Roshi Career\nComplete Functional App\nFlutter Firebase Provider RestAPIs Social Auth RestAPIS\nRoshi is a specialized career app akin to Linkedin, tailored for recruiters andjob seekers, featuring a built-in CV generator for streamlined professional profile creation\n\n.",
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

  // Widget _buildResumeUI() {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Row(
  //         children: [
  //           Image.asset(
  //             "images/rs.png",
  //             width: 90,
  //             height: 90,
  //             fit: BoxFit.cover,
  //           ),
  //           const SizedBox(width: 16),
  //           const Expanded(
  //             child: Column(
  //               crossAxisAlignment: CrossAxisAlignment.start,
  //               children: [
  //                 Text(
  //                   "ISHAAN AGARWAL",
  //                   style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
  //                 ),
  //                 SizedBox(height: 8),
  //                 Text(
  //                   "New Delhi, India 110034",
  //                   style: TextStyle(fontSize: 12),
  //                 ),
  //                 Text("+91 22 5555 3345", style: TextStyle(fontSize: 12)),
  //                 Text("i.agarwal@sample.in", style: TextStyle(fontSize: 12)),
  //               ],
  //             ),
  //           ),
  //         ],
  //       ),
  //       const SizedBox(height: 20),
  //       _section(
  //         "PROFESSIONAL SUMMARY",
  //         "Customer-focused Retail Sales professional with in-depth understanding...",
  //       ),
  //       _section(
  //         "CORE QUALIFICATIONS",
  //         "• Cash register operation\n• POS system operation\n• Teamwork\n• Retail merchandising expertise",
  //       ),
  //       _section(
  //         "EDUCATION",
  //         "Oxford Software Institute & Oxford School of English, New Delhi, India, 2018\nFinancial Accounting",
  //       ),
  //     ],
  //   );
  // }

  // Widget _section(String title, String content) {
  //   return Padding(
  //     padding: const EdgeInsets.only(bottom: 24.0),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Container(
  //           height: 2.5,
  //           width: 150,
  //           color: const Color.fromARGB(255, 150, 13, 4),
  //         ),
  //         const SizedBox(height: 6),
  //         Row(
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           children: [
  //             SizedBox(
  //               width: 150,
  //               child: Text(
  //                 title,
  //                 style: const TextStyle(
  //                   fontSize: 16,
  //                   fontWeight: FontWeight.bold,
  //                   color: Color.fromARGB(255, 150, 13, 4),
  //                 ),
  //               ),
  //             ),
  //             const SizedBox(width: 16),
  //             Expanded(child: Text(content)),
  //           ],
  //         ),
  //       ],
  //     ),
  //   );
  // }

  Future<Uint8List> _buildPdf(PdfPageFormat format) async {
    final pdf = pw.Document();
    final profileImage = pw.MemoryImage(
      (await rootBundle.load('images/rs.png')).buffer.asUint8List(),
    );
    pdf.addPage(
      pw.MultiPage(
        margin: const pw.EdgeInsets.only(
          top: 20,
          left: 30,
          right: 30,
          // bottom: 5,
        ),
        // <-- yahan MultiPage kar diya
        pageFormat: PdfPageFormat.a4,
        // margin: const pw.EdgeInsets.all(20),
        build: (pw.Context context) {
          return [
            pw.Container(height: 60, color: PdfColor.fromHex("#A2383F")),

            pw.SizedBox(height: 20),
            pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Container(
                  height: 100,
                  width: 100,
                  child: pw.ClipRRect(
                    horizontalRadius: 8,
                    verticalRadius: 8,
                    child: pw.Image(profileImage, fit: pw.BoxFit.cover),
                  ),
                ),
                pw.SizedBox(width: 60),
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      "ARHAM SARWAR",
                      style: pw.TextStyle(
                        fontSize: 26,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.SizedBox(height: 8),
                    pw.Text("+92 308 4695012"),
                    pw.SizedBox(height: 3),

                    pw.Text("arhamsarwar786@gmail.com"),
                    pw.SizedBox(height: 3),

                    pw.Text("Linkedin/arham-sarwar-a1b56b176"),
                  ],
                ),
              ],
            ),
            pw.SizedBox(height: 20),
            pw.Container(
              height: 2.5,
              width: 150,
              color: PdfColor.fromHex("#A2383F"),
            ),
            pw.Divider(height: 2, color: PdfColor.fromHex("#A2383F")),
            pw.Container(
              height: 2.5,
              width: 150,
              color: PdfColor.fromHex("#A2383F"),
            ),
            pw.SizedBox(height: 6),
            _pdfSection(
              "PROFESSIONAL SUMMARY",
              "Senior Flutter Developer with 6+ years of experience in mobile app development, backend integration, and cloud deployment. Skilled in Flutter, Firebase, CI/CD, and DevOps, with expertise in backend systems and Al solutions. Passionate about building scalable, high-quality applications that drive innovation.",
            ),
            pw.SizedBox(height: 20),
            pw.Container(
              height: 2.5,
              width: 150,
              color: PdfColor.fromHex("#A2383F"),
            ),
            pw.Divider(height: 2, color: PdfColor.fromHex("#A2383F")),
            pw.Container(
              height: 2.5,
              width: 150,
              color: PdfColor.fromHex("#A2383F"),
            ),
            pw.SizedBox(height: 6),
            _buildJobEntry(
              subtitle: "FBachelors in Information Technology",
              title: "EDUCATION",
              location: "University of Punjab Lahore",
              date: "2019-2023",
              description: "",
              // "Developed mobile apps using Flutter and Firebase. Implemented booking and scheduling features.",
            ),

            // pw.SizedBox(height: 2),
            _buildJobEntry(
              subtitle: "Fs.c Pre-Engineering",
              title: "",
              location: "Islamia College, Lahore",
              date: "2016-2019",
              description: "",
              // "Developed mobile apps using Flutter and Firebase. Implemented booking and scheduling features.",
            ),
            _buildJobEntry(
              subtitle: "Matric",
              title: "",
              location: "Islamia High School, Lahore",
              date: "2016-2019",
              description: "",
              // "Developed mobile apps using Flutter and Firebase. Implemented booking and scheduling features.",
            ),
            pw.SizedBox(height: 20),
            pw.Container(
              height: 2.5,
              width: 150,
              color: PdfColor.fromHex("#A2383F"),
            ),
            pw.Divider(height: 2, color: PdfColor.fromHex("#A2383F")),
            pw.Container(
              height: 2.5,
              width: 150,
              color: PdfColor.fromHex("#A2383F"),
            ),
            pw.SizedBox(height: 6),

            // ✅ EXPERIENCE USING _buildJobEntry DESIGN SAME AS SECTION
            _buildJobEntry(
              title: "EXPERIENCE",
              subtitle:
                  "Full Stack Developer (Flutter + Backend + Deployments) [Promoted]",
              location: "SecureHops www.securehops.com",
              date: "Sept 2023- Jan 2025",
              description:
                  "Developed cross-platform mobile apps using Flutter and Firebase\n.Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications\n. Implemented CI/CD pipelines and cloud deployments (AWS/GCP)\n.Promoted for delivering high-quality solutions and mentoring junior developers.",
            ),
            _buildJobEntry(
              subtitle: "Team Lead (Flutter + Backend) [Promoted]",
              title: "",
              location: "SecureHops | www.securehops.com",
              date: "Jan 2023 - Jan 2025",
              description:
                  "Developed cross-platform mobile apps using Flutter and Firebase.\n Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.\nImplemented CI/CD pipelines and cloud deployments (AWS/GCP).\nPromoted for delivering high-quality solutions and mentoring junior developers.",
            ),
            _buildJobEntry(
              subtitle: "Senior Flutter Developer + Backend [Promoted]",
              title: "",
              location: "SecureHops | www.securehops.com",
              date: "July 2022 - Jan 2025",
              description:
                  "Developed cross-platform mobile apps using Flutter and Firebase.\nIntegrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.\n Implemented CI/CD pipelines and cloud deployments (AWS/GCP).\nPromoted for delivering high-quality solutions and mentoring junior developers.",
            ),
            _buildJobEntry(
              subtitle: "Flutter Developer",
              title: "",
              location: "TYDIUP LIMITED",
              date: "April 2024 - Sept 2025",
              description:
                  "Designed and developed a mobile app to connect customers with on-demand cleaning services across the UK.\n Implemented user-friendly booking, scheduling, and service management features.\n Built secure payment and customer profile modules to streamline the service process",
            ),
            _buildJobEntry(
              title: "",

              subtitle: "Flutter Developer",
              location: "Salamgram.inc",
              date: "AMar 2019-Jan 2025",
              description:
                  "As a Flutter Developer, Contributing to the success of Salamly: Muslim Daily App a comprehensive app for\nMuslimes with 50K + download\nDeveloped features for daily daily prayers, Quran and Islamic tools to enhance user engagement\nPlayed a key role in achieving over 50,000 downloads through optimized performance and user-focused updates",
            ),
            _buildJobEntry(
              title: "",

              subtitle: "Flutter Developer",
              location: "Fiverr | Upwork",
              date: "April 2020 - Sept 2022",
              description:
                  "Worked as a Freelance Flutter Developer on Fiverr, Upwork delivering high quality flutter and backend solutions.\n.Completed diverse projects with a focus on mobile apps, APIs, and scalable backend systems",
            ),
            _buildJobEntry(
              title: "",

              subtitle: "Flutter Developer",
              location: "Sendsorta",
              date: "Sept 2024- Dec 2024",
              description:
                  "Delivered high-quality solutions with strong technical expertise, ensuring tasks of any size were completed\nefficiently.\nApplied leadership skills to manage projects holistically and drive team success.\nContributed proactively by suggesting innovative ideas beyond assigned tickets.\nRecognized for being a reliable asset to teams and projects in Flutter/FlutterFlow development.",
            ),
            _buildJobEntry(
              title: "",

              subtitle: "Flutter Developer",
              location: "WeTeach",
              date: "Dec 2024 - Present",
              description:
                  "Developed and launched an app with 5K+ downloads and a 12+ content rating.\n. Built a platform enabling users to sign up and earn by sharing their knowledge and skills.\nIntegrated features for learners to hire experts for quick professional guidance.\nDesigned solutions that help users solve problems efficiently and gain the right direction.",
            ),
            _buildJobEntry(
              title: "",

              subtitle: "CTO & Flutter Developer",
              location: "Harry Clark",
              date: "",
              description:
                  "Currently working as a CTO & Senior Flutter Developer for an Islamic App, Wirdbook, with over 10,000 downloads\n. Built and maintained core features using Flutter and APIs, improving load times 70% and boosting user retension\n.Fouced on delivering a spiritually enriching experience with design and innovative features\n.Achieved 10K+ downloads through robust performance, user engagement and continuous updates",
            ),
            _buildJobEntry(
              title: "",

              subtitle: "CTO & Flutter Developer",
              location: "Griot Connects",
              date: "",
              description:
                  "Developed a mobile app for users to buy and sell eBooks online.\nImplemented secure authentication, payment integration, and digital library management.\nEnabled easy upload, search, and purchase of eBooks with a smooth user experience.\nBuilt a scalable FlutterFlow-based solution to support growing user and content needs.",
            ),
            _buildJobEntry(
              title: "",

              subtitle: "CTO & Flutter Developer",
              location: "IQRA QURAN APP",
              date: "",
              description:
                  "Led the development of the IQRA Quran App, providing offline access to the Holy Quran.\nDirected the technical strategy and architecture to ensure scalability, security, and smooth user experience.\nFocused on ease of use, designing an intuitive interface for seamless navigation of Surahs and Juz.\nOversaw end-to-end development, ensuring the app met high performance and accessibility standards.",
            ),
            _buildJobEntry(
              title: "",

              subtitle: "CTO & Flutter Developer",
              location: "JoinCircleUp",
              date: "",
              description:
                  " Developed a Flutter mobile app for students to find jobs.\nBuilt Flutter web panels for employers to post jobs and admins to manage features.\n Managed the end-to-end development and deployment of the platform",
            ),
            _buildJobEntry(
              title: "",

              subtitle: "Senior Flutter & Backend Developer",
              location: "OnPlo",
              date: "",
              description:
                  "Built a secure all-in-one platform with chat, storage, jobs, accounts, and payments.\nDeveloped the Flutter mobile app and NestJS backend for scalability and security.\nDelivered a unified digital solution under one roof",
            ),
            _buildJobEntry(
              title: "",

              subtitle: "Senior Developer",
              location: "OnPlo",
              date: "",
              description:
                  "Developed the Umazing eCommerce app with seamless product browsing and purchasing features.\nBuilt a scalable Flutter solution ensuring smooth UI/UXand secure transactions.\nContributed to the end-to-end development and deployment of the app.",
            ),
            _buildJobEntry(
              title: "",
              subtitle: "Senior Developer",
              location: "NubesSIM",
              date: "",
              description:
                  "Developed the Nubes app for online eSIM purchase and global usage.\nImplemented secure transactions, account management, and eSIM activation ",
            ),

            _buildJobEntry(
              subtitle: "Team Lead (Flutter + Backend) [Promoted]",
              title: "",
              location: "SecureHops | www.securehops.com",
              date: "Jan 2023 - Jan 2025",
              description:
                  ". Developed cross-platform mobile apps using Flutter and Firebase\n. Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications\n.Implemented CI/CD pipelines and cloud deployments (AWS/GCP)\n.Promoted for delivering high-quality solutions and mentoring junior developers.",
            ),
            _buildJobEntry(
              subtitle: "Team Lead (Flutter + Backend) [Promoted]",
              title: "",
              location: "SecureHops | www.securehops.com",
              date: "Jan 2023 - Jan 2025",
              description:
                  ". Developed cross-platform mobile apps using Flutter and Firebase\n. Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications\n.Implemented CI/CD pipelines and cloud deployments (AWS/GCP)\n.Promoted for delivering high-quality solutions and mentoring junior developers.",
            ),
            _buildJobEntry(
              subtitle: "Team Lead (Flutter + Backend) [Promoted]",
              title: "",
              location: "SecureHops | www.securehops.com",
              date: "Jan 2023 - Jan 2025",
              description:
                  ". Developed cross-platform mobile apps using Flutter and Firebase\n. Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications\n.Implemented CI/CD pipelines and cloud deployments (AWS/GCP)\n.Promoted for delivering high-quality solutions and mentoring junior developers.",
            ),
            _buildJobEntry(
              subtitle: "Team Lead (Flutter + Backend) [Promoted]",
              title: "",
              location: "SecureHops | www.securehops.com",
              date: "Jan 2023 - Jan 2025",
              description:
                  ". Developed cross-platform mobile apps using Flutter and Firebase\n. Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications\n.Implemented CI/CD pipelines and cloud deployments (AWS/GCP)\n.Promoted for delivering high-quality solutions and mentoring junior developers.",
            ),
            _buildJobEntry(
              subtitle: "Team Lead (Flutter + Backend) [Promoted]",
              title: "",
              location: "SecureHops | www.securehops.com",
              date: "Jan 2023 - Jan 2025",
              description:
                  ". Developed cross-platform mobile apps using Flutter and Firebase\n. Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications",
            ),
            _buildJobEntry(
              subtitle: "Team Lead (Flutter + Backend) [Promoted]",
              title: "",
              location: "SecureHops | www.securehops.com",
              date: "Jan 2023 - Jan 2025",
              description:
                  ". Developed cross-platform mobile apps using Flutter and Firebase\n. Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications",
            ),
            pw.Container(
              height: 2.5,
              width: 150,
              color: PdfColor.fromHex("#A2383F"),
            ),
            pw.Divider(height: 2, color: PdfColor.fromHex("#A2383F")),
            pw.Container(
              height: 2.5,
              width: 150,
              color: PdfColor.fromHex("#A2383F"),
            ),
            pw.SizedBox(height: 6),

            _buildJobEntry(
              subtitle: "FPush Notifications (FCM, APNs)",
              location: "",
              date: "",
              title: "SKILLS",
              description: "",
            ),
            _buildJobEntry(
              subtitle: "Firebase Suite ",
              location: "",
              date: "",
              title: "",
              description:
                  " Auth, Firestore, Storage, Cloud Functions, Messaging",
            ),
            _buildJobEntry(
              subtitle: "Backend Development  ",
              location: "",
              date: "",
              title: "",
              description: "- Node.js, Laravel, REST, GraphQL, Express.js",
            ),
            _buildJobEntry(
              subtitle: "State Management",
              location: "",
              date: "",
              title: "",
              description: "- Provider, Riverpod, BLoC, GetX, Cubit",
            ),
            _buildJobEntry(
              subtitle: "DevOps & Deployment",
              location: "",
              date: "",
              title: "",
              description:
                  "- CI/CD, Docker, Kubernetes, GitHub Actions, Bitbucket Pipelines",
            ),
            _buildJobEntry(
              subtitle: "Al & ML Integration ",
              location: "",
              date: "",
              title: "",
              description: "-TensorFlow Lite, Firebase ML Kit, OpenAl APIs",
            ),
            _buildJobEntry(
              subtitle: "Databases",
              location: "",
              date: "",
              title: "",
              description: "-MySQL, PostgreSQL, MongoDB, SQLite",
            ),
            _buildJobEntry(
              subtitle: "Version Control ",
              location: "",
              date: "",
              title: "",
              description: "-Git, GitHub, GitLab, Bitbucket",
            ),

            pw.SizedBox(height: 10),
            pw.Container(
              height: 2.5,
              width: 150,
              color: PdfColor.fromHex("#A2383F"),
            ),
            pw.Divider(height: 2, color: PdfColor.fromHex("#A2383F")),
            pw.Container(
              height: 2.5,
              width: 150,
              color: PdfColor.fromHex("#A2383F"),
            ),
            pw.SizedBox(height: 6),
            _buildJobEntry(
              title: "PROJECT",
              subtitle: "Sendsorta",
              location: "",
              date: "Complete Functional App",
              description:
                  "SENDSORTA is a dedicated parent-carer app that providespersonalized guidance, 24/7 support, and expert-ledresources for raising children with special needs.",
            ),
            _buildJobEntry(
              title: "",

              subtitle: "Griot Connects",
              location: "",
              date: "Complete Functional App",
              description:
                  "Griot Connects is an online platform to sell and purchase eBooks with ease, bringing authors and readers together in one place. It empowers storytellers to share their works globally while while giving readers instant access to meaningful digital content.",
            ),
            _buildJobEntry(
              title: "",

              subtitle: "CircleUp",
              location: "",
              date: "Complete Functional App",
              description:
                  "The JOBs platform connects students with employment opportunities while enabling employers to post jobs easily. Built with Flutter, it features a mobile app for students and a web-based panel for employees and admins with full control and management.",
            ),
            _buildJobEntry(
              title: "",

              subtitle: "OnFekwa",
              location: "",
              date: "Complete Functional App",
              description:
                  "OnFekwa is a French mobile app designed to help users discover the best nearby places based on their current location. I contributed as a Senior FlutterFlow Developer, focusing on building smooth and intuitive user experiences. The app is set to launch soon, bringing local discovery to users in France.",
            ),
            _buildJobEntry(
              title: "",

              subtitle: "Hikary",
              location: "",
              date: "Complete Functional App",
              description:
                  "Hikary isa smart vehicle management app that helps users track current, past, and future maintenance schedules. It allows monitoring of vehicle condition, mileage, and overall performance from a single platform. I worked as a Senior Flutter Developer, ensuring smooth functionality and a userfriendly experience.",
            ),
            _buildJobEntry(
              title: "",

              subtitle: "Yobbalema",
              location: "",
              date: "Complete Functional App",
              description:
                  "Yobbalema is an online driving app that connects customers with drivers for convenient rides. I worked as an lonic Developer (Capacitor), focusing on fixing critical issues and ensuring smooth functionality. The app is available on both Android and iOS platforms.",
            ),
            _buildJobEntry(
              title: "",

              subtitle: "Mutaqi Quran App",
              location: "",
              date: "Complete Functional App",
              description:
                  "Mutaqi Quran App is a digital Quran application serving a large and growingccommunity of users. It provides easy access to the Holy Quran with featurescthat enhance the reading and learning experience. I worked in React Nativecto manage and handle the core business logic of the mobile app.",
            ),
            _buildJobEntry(
              title: "",

              subtitle: "Bissi Player",
              location: "",
              date: "Complete Functional App",
              description:
                  "Bissi Player is an Africa-based streaming app that allows users to watch movies and news online using IPTV APIs. The app was built with both Pro and Lite versions to cater to different user needs. I worked as ",
            ),
            _buildJobEntry(
              title: "",

              subtitle: "Kamaee",
              location: "",
              date: "Complete Functional App",
              description:
                  "Kamaee is a local Pakistani online marketplace app, inspired by platforms like Fiverr, where users can offer and hire services. It enables freelancers and clients to connect easily within the local ecosystem. I worked in React Native to manage and implement the business logic of the application. ",
            ),
            _buildJobEntry(
              title: "",

              subtitle: "WirdBook",
              location: "",
              date: "Complete Functional App",
              description:
                  "The Wird Book is a spiritual guide of daily litanies rooted in Prophetic traditions, compiled by Shaykh Hazem Abughazaleh. It serves as an accessible path for seekers of God, inspired by the teachings of Imam Abulhasan Al-Shadhili. ",
            ),
            _buildJobEntry(
              title: "",

              subtitle: "WeTeachs",
              location: "",
              date: "Complete Functional App",
              description:
                  "Sign up and earn by sharing your knowledge-any skill you've learned could help someone in need. If you're stuck and can't solve a problem, hire an expert for quick, professional guidance to get you on the right path.",
            ),
            _buildJobEntry(
              title: "",

              subtitle: "Nubes App",
              location: "",
              date: "Complete Functional App",
              description:
                  "A seamless platform to purchase eSIMs online and use them worldwide without the hassle of physical SIM cards. It offers instant connectivity, global coverage, and easy activation for travelers and professionals.",
            ),
            _buildJobEntry(
              title: "",

              subtitle: "OnPlo",
              location: "",
              date: "Complete Functional App",
              description:
                  "OnPlo is a digital ecosystem designed to keep user data and activities secure under one platform. It brings together chat, storage, jobs, accounts, and payments all in one roof. I am working as a Senior Flutter Developer and Backend NestjS Developer, building a seamless and secure experience.",
            ),
            _buildJobEntry(
              title: "",

              subtitle: "Umazing",
              location: "",
              date: "Complete Functional App",
              description:
                  "Umazing is a feature-rich eCommerce app built to provide users with a seamless online shopping experience. It offers product browsing, secure payments, and smooth order management within one platform. I worked as a Senior Flutter Developer at Umazing, focusing on building a highperforming and user-friendly app.",
            ),
            _buildJobEntry(
              title: "",

              subtitle: "Visual Fraction Calculator",
              location: "",
              date: "Complete Functional App",
              description:
                  "Visual Fraction Calculator is a mobile app designed to make fraction calculations easy and accessible on the go. It was developed for both Android and iOS platforms, providing a simple yet powerful tool for students and professionals. I contributed to building and refining the app to deliver accurate and user-friendly functionality.",
            ),
            _buildJobEntry(
              title: "",

              subtitle: "Rafeal",
              location: "",
              date: "Complete Functional App",
              description:
                  "Rafeal is a mobile app developed for small organizations to streamline business formula calculations. It helps users analyze data and predict potential correlations for smarter decision-making. The app is designed to be efficient, accurate, and user-friendly for professional use.",
            ),
            _buildJobEntry(
              title: "",

              subtitle: "PizzaPlay",
              location: "",
              date: "Complete Functional App",
              description:
                  "PizzaPlay is an Italian app that merges pizza delivery with fun in-app games for customers. I worked as a Flutter and FlutterFlow Developer, integrating dynamic games and improving delivery management.",
            ),
            _buildJobEntry(
              title: "",

              subtitle: "FAMS",
              location: "",
              date: "Complete Functional App",
              description:
                  "FAMS is a live tracking app built for drivers to monitor routes and performance. I worked as a Flutter Developer, fixing major bugs and improving the real-time tracking features.",
            ),
            _buildJobEntry(
              title: "",

              subtitle: "BargainEx",
              location: "",
              date: "Complete Functional App",
              description:
                  "Bargain Exchange is your ultimate platform for buying and selling, offering a diverse range of categories from electronics to fashion and collectibles\n\n\n\n\n",
            ),

            // _buildJobEntry(
            //   title: "",

            //   subtitle: "ohReady",
            //   location: "",
            //   date: "Complete Functional App",
            //   description:
            //       "With Oh Ready you can order food from your mobile phone in your town. OhReady will delivery your food at your door step",
            // ),
            _buildJobEntry(
              title: "",

              subtitle: "InstaCalm Anxiety",
              location: "",
              date: "Flow Setup + Payments",
              description:
                  "InstaCalm Anxiety Treatment app, developed by a top U.S. anxiety therapist, employs 30+ Cognitive Behavioural Hypnotherapy Sessions for instant anxiety relief.",
            ),
            _buildJobEntry(
              title: "",

              subtitle: "Funky",
              location: "",
              date: "Full Stack (Frontend+Backend)",
              description:
                  "Funky is a multifaceted social media application offering modes for creators,kids, and advertisers to engage and earn",
            ),
            _buildJobEntry(
              title: "",

              subtitle: "Roshi Career",
              location: "",
              date: "Complete Functional App",
              description:
                  "Roshi is a specialized career app akin to Linkedin, tailored for recruiters and job seekers, featuring a built-in CV generator for streamlined professional profile creation.",
            ),

            _buildJobEntry(
              title: "",

              subtitle: "Fittech",
              location: "",
              date: "Complete Functional App",
              description:
                  "Fittech App, designed for gyms and Spanish speakers, is a fitness-oriented application facilitating daily fitness tracking. Tailored to enhance the workout experience, it integrates seamlessly with a focus on Spanish-language users.",
            ),
            _buildJobEntry(
              title: "",

              subtitle: "Ping",
              location: "",
              date: "Complete Functional App",
              description:
                  "Ping, a dynamic social media app, facilitates local connections with features like nearby contacts, friend connections, news feeds, and posts.",
            ),
            _buildJobEntry(
              title: "",

              subtitle: "AirHomeRestaurant",
              location: "",
              date: "Complete Functional App",
              description:
                  "AirHomeRestaurant is a specialized application catering to a specific restaurant, featuring a dual interface for sellers and buyers, akin to platforms like FoodPanda. ",
            ),
            _buildJobEntry(
              title: "",

              subtitle: "IQRA Quran App",
              location: "",
              date: "Complete Functional App",
              description:
                  "IQRA is a Quran app offering features like Quranic content, prayer times tasbeeh, and information on names of Allah and Prophet Muhammad.\n\n\n\n ",
            ),

            _buildJobEntry(
              title: "",

              subtitle: "MyCash",
              location: "",
              date: "Complete Functional App\n",
              description:
                  "MyCash is a no-interest loan application designed to provide easy and compassionate financial assistance to users in need, offering a user-friendly",
            ),
            _buildJobEntry(
              title: "",

              subtitle: "Flavourz Restaurant",
              location: "",
              date: "Complete Functional App",
              description:
                  "Flavourz is a dedicated food application tailored for a specific restaurant, offering a seamless and specialized platform for customers to explore",
            ),
          ];
        },
      ),
    );
    return pdf.save();
  }

  /// ---------- PDF SECTION ----------
  pw.Widget _pdfSection(String title, String content) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 24.0, top: 4),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.SizedBox(
                width: 150,
                child: pw.Text(
                  title,
                  style: pw.TextStyle(
                    fontSize: 16,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColor.fromHex("#A2383F"),
                  ),
                ),
              ),
              pw.SizedBox(width: 16),
              pw.Expanded(
                child: pw.Text(
                  content,
                  style: const pw.TextStyle(fontSize: 12),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// ---------- EXPERIENCE JOB ENTRY ----------
  pw.Widget _buildJobEntry({
    required String title,
    required String subtitle,
    required String location,
    required String date,
    required String description,
  }) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 10.0, top: 4),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.SizedBox(height: 6),
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.SizedBox(
                width: 150,
                child: pw.Text(
                  title,
                  style: pw.TextStyle(
                    fontSize: 15,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColor.fromHex("#A2383F"),
                  ),
                ),
              ),
              pw.SizedBox(width: 16),
              pw.Expanded(
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      subtitle,
                      style: pw.TextStyle(
                        fontSize: 14,
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.black,
                        // color: PdfColor.fromHex("#A2383F"),
                      ),
                    ),
                    pw.SizedBox(height: 3),
                    pw.Text(
                      date,
                      style: pw.TextStyle(fontSize: 10, color: PdfColors.black),
                    ),
                    pw.SizedBox(height: 3),

                    pw.Text(
                      location,
                      style: pw.TextStyle(
                        fontSize: 11,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.SizedBox(height: 5),
                    pw.Text(
                      description,
                      style: const pw.TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
