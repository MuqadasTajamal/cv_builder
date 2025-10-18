import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';

class Cv4Screen extends StatefulWidget {
  const Cv4Screen({super.key});

  @override
  State<Cv4Screen> createState() => _Cv4ScreenState();
}

class _Cv4ScreenState extends State<Cv4Screen> {
  final String nameLine1 = 'Arham Sarwar';
  final String phone = "+92 308 4695012";
  final String email = "arhamsarwar786@gmail.com";
  final String linkedIn = "Linkedin/arham-sarwar-a1b56b176";

  final String title = 'Flutter Developer | Backend Engineer';
  final String summary =
      "Senior Flutter Developer with 6+ years of experience in mobile app development, backend integration, and cloud deployment. Skilled in Flutter, Firebase, CI/CD, and DevOps, with expertise in backend systems and AI solutions. Passionate about building scalable, high-quality applications.";

  final List<String> coreSkills = [
    'Flutter Development',
    'Backend (Node.js, Firebase)',
    'RESTful APIs',
    'UI/UX Design',
    'Version Control (Git)',
    'App Deployment',
  ];
  final List<String> languages1 = ['English', 'Urdu'];
  final List<String> AI = [
    '.Taughtlifesavingskillsand CPRclasses',
    'Red Cross volunteer',
  ];
  final List<String> intrests = [
    'RecreationalFootballLeague teamcaptain'
        '\nTwo-timeleaguechampions'
        '\nLocalcommunitytheatre: performedplaysandshows',
  ];
  final education = [
    {
      'degree': 'Bachelor of Science in Computer Science (BSCS)',
      'institution': 'University of Central Punjab (UCP)',
      'period': '2019 - 2023',
      'details': [
        'Graduated with strong academic standing and practical expertise in Flutter and backend development.',
        'Completed final year project focused on cross-platform app development using Flutter and Firebase.',
        'Actively participated in coding competitions, software exhibitions, and tech events.',
      ],
    },
    {
      'degree': 'Intermediate in Pre-Engineering',
      'institution': 'Punjab Group of Colleges, Lahore',
      'period': '2017 - 2019',
      'details': [
        'Focused on mathematics and computer science foundations.',
        'Built a strong analytical and problem-solving base that contributed to software development skills.',
      ],
    },
    {
      'degree': 'Matriculation (Science)',
      'institution': 'Divisional Public School (DPS), Lahore',
      'period': '2015 - 2017',
      'details': [
        'Completed secondary education with distinction.',
        'Demonstrated early interest in technology and programming.',
      ],
    },
  ];
  final List<Map<String, dynamic>> experience = [
    {
      'role':
          'Full Stack Developer (Flutter + Backend + Deployments) [Promoted]',
      'company': 'Securehops | www.securehops.com',
      'period': 'Sept 2023 - Jan 2025',
      'bullets': [
        'Developed cross-platform mobile apps using Flutter and Firebase.',
        'Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.',
        'Implemented CI/CD pipelines and cloud deployments (AWS/GCP).',
        'Mentored junior developers and delivered high-quality solutions.',
      ],
    },
    {
      'role': 'Team Lead (Flutter + Backend) [Promoted]',
      'company': 'Securehops | www.securehops.com',
      'period': 'Jan 2023 - Jan 2025',
      'bullets': [
        'Developed cross-platform mobile apps using Flutter and Firebase.',
        'Integrated and developed backend APIs (Node.js, Laravel, GraphQL).',
        'Implemented CI/CD pipelines and cloud deployments (AWS/GCP).',
        'Led team of developers and guided architecture decisions.',
      ],
    },
    {
      'role': 'Senior Flutter Developer + Backend (Promoted)',
      'company': 'Securehops | www.securehops.com',
      'period': 'July 2022 - Jan 2025',
      'bullets': [
        'Developed mobile apps using Flutter and Firebase.',
        'Integrated and developed backend APIs (Node.js, Laravel, GraphQL).',
        'Implemented CI/CD pipelines and deployments (AWS/GCP).',
      ],
    },
  ];
  final List<Map<String, dynamic>> experience2 = [
    {
      'role': 'Flutter Developer Salamyarniq',

      'period': 'Mar 2019 - Jan 2025',
      'bullets': [
        'Contributed to the success of Salamly: Muslim Daily App with 50k+ downloads.',
        'Developed features for daily Qur’an, prayer times, and Islamic tools.',
        'Enhanced app performance by optimizing backend communication.',
      ],
    },
    {
      'role': 'Flutter Developer Fiverr | Upwork',

      'period': 'April 2020 - Sept 2022',
      'bullets': [
        'Completed strong projects with smooth delivery and stable client satisfaction.',
        'Maintained a strong reputation with clean communication and technical delivery.',
      ],
    },
    {
      'role': 'Senior Flutter Developer Digital Khata',
      'period': 'Mar 2022 - Dec 2022',
      'bullets': [
        'Developed a responsive digital marketplace for online stores.',
        'Integrated Firebase backend and real-time database.',
      ],
    },
    {
      'role': 'CTO & Flutter Developer Student Jobs',
      'period': 'Present',
      'bullets': [
        'Developed a Flutter mobile app for students to find jobs.',
        'Managed end-to-end deployment and platform scalability.',
      ],
    },
    {
      'role': 'Senior Flutter Developer DoPyMe',
      'period': 'Present',
      'bullets': [
        'Developed the Amazing eCommerce app with seamless product browsing and purchasing features.',
        'Built a scalable Flutter solution ensuring smooth UI/UX and secure transactions.',
        'Contributed to the end-to-end development and deployment of the app.',
      ],
    },
    {
      'role': 'Flutter Developer WeeDoot',

      'period': 'Sept 2024 - Dec 2024',
      'bullets': [
        'Delivered high-quality Flutter solutions with strong technical expertise.',
        'Applied leadership skills to manage project teams effectively.',
        'Recognized for innovative ideas and advanced development approaches.',
      ],
    },
    {
      'role': 'Flutter Developer Umaging',
      'period': 'Aug 2021 - Feb 2022',
      'bullets': [
        'Built a smooth and visually appealing e-commerce mobile app.',
        'Integrated secure payment gateways and real-time inventory updates.',
        'Implemented RESTful APIs and product filtering features.',
        'Collaborated with QA team for performance testing and bug fixes.',
      ],
    },
    {
      'role': 'Flutter Developer WeeDoot',

      'period': 'Dec 2024 - Present',
      'bullets': [
        'Built and launched an app with 5k+ downloads and a 12+ content rating.',
        'Developed learning modules and improved user engagement.',
        'Built features for helping users polish skills and gain knowledge.',
      ],
    },
    {
      'role': 'CTO & Flutter Developer Harry Clark',

      'period': 'Dec 2024 - Present',
      'bullets': [
        'Working as CTO & Senior Flutter Developer for Islamic App: Wordibook.',
        'Led development for 10,000+ downloads ensuring scalability and retention.',
        'Architected cloud-based infrastructure and improved overall performance.',
      ],
    },
    {
      'role': 'CTO & FlutterFlow Developer Grob Contents',

      'period': 'Present',
      'bullets': [
        'Developed mobile app for users to buy and sell eBooks online.',
        'Implemented secure authentication, payment integration, and digital library management.',
        'Built scalable backend services to support growing content needs.',
      ],
    },

    {
      'role': 'CTO & Flutter Developer IQRA Quran App',

      'period': 'Present',
      'bullets': [
        'Led development of the IQRA Quran App with offline Quran access.',
        'Designed and deployed secure backend systems with modern UI/UX.',
      ],
    },
  ];
  final List<Map<String, dynamic>> experience3 = [
    {
      'role': 'CTO & Flutter Developer IQRA Quran App',

      'period': 'Present',
      'bullets': [
        'Led development of the IQRA Quran App with offline Quran access.',
        'Designed and deployed secure backend systems with modern UI/UX.',
        'Delivered a complete Islamic experience for reading, learning, and listening to Qur’an.',
      ],
    },
    {
      'role': 'CTO & Flutter Developer Jobie App',

      'period': 'Present',
      'bullets': [
        'Developed a Flutter mobile app for students to find jobs.',
        'Built Flutter web portal for employers and admins.',
        'Managed end-to-end deployment and release processes.',
      ],
    },
    {
      'role': 'Senior Flutter & Backend Developer OnPiO',

      'period': 'Present',
      'bullets': [
        'Built a secure all-in-one platform with chat, storage, jobs, and payments.',
        'Developed Flutter mobile app and NestJS backend.',
        'Ensured seamless authentication and cloud scalability.',
      ],
    },
    {
      'role': 'Senior Flutter Developer OnDev',

      'period': 'Present',
      'bullets': [
        'Developed an amazing eCommerce app with seamless product browsing.',
        'Built a scalable Flutter solution ensuring smooth UI/UX.',
        'Delivered end-to-end solution for deployment of the app.',
      ],
    },
    {
      'role': 'Senior Flutter Developer NubesSIM',

      'period': 'Present',
      'bullets': [
        'Developed the Nubes app for online eSIM purchase and activation.',
        'Implemented secure transactions and account management features.',
        'Delivered a reliable Flutter solution enabling worldwide connectivity.',
      ],
    },
  ];
  final List<Map<String, String>> projects = [
    {
      'title': 'Sendorsta',
      'subtitle':
          'A dedicated parent-care app providing guidance, education, and empowerment for families with special needs children.',
    },
    {
      'title': 'Griot Connects',
      'subtitle':
          'An online platform to sell and purchase eBooks with ease, featuring in-app chat, analytics, and secure payments.',
    },
    {
      'title': 'CircleUp',
      'subtitle':
          'Empowers students with employment opportunities and skill programs via real-time analytics and automated matching.',
    },
    {
      'title': 'OnFekwa',
      'subtitle':
          'A mobile app designed to help users discover the best restaurants nearby with live menus, booking, and location services.',
    },
    {
      'title': 'Hikary',
      'subtitle':
          'A social networking app allowing users to share updates, interact with friends, and discover trending topics.',
    },
    {
      'title': 'YobleLamea',
      'subtitle':
          'A driving-hub app connecting customers with drivers for rides, deliveries, and corporate transport.',
    },
    {
      'title': 'Muttaqi Quran App',
      'subtitle':
          'An Islamic app featuring Quran recitation, tafseer, and prayer timings with a spiritual and modern experience.',
    },
    {
      'title': 'Bissi Player',
      'subtitle':
          'A media streaming app enabling users to watch Islamic content with AI-based recommendations.',
    },
  ];
  final List<Map<String, String>> projects2 = [
    {
      'title': 'Kamaee',
      'subtitle':
          'A job-platform marketplace connecting businesses and professionals through AI-driven hiring tools.',
    },
    {
      'title': 'WirdBook',
      'subtitle':
          'A spiritual guide app for daily Islamic readings, duas, and progress tracking.',
    },
    {
      'title': 'WeTeachs',
      'subtitle':
          'An e-learning app enabling schools and parents to manage lessons and student progress effectively.',
    },
    {
      'title': 'Nubes App',
      'subtitle':
          'An eSIM management app offering secure purchases, activation, and global usage tracking.',
    },
    {
      'title': 'OnPilo',
      'subtitle':
          'A seamless e-commerce app providing subscription and product purchase services worldwide.',
    },
    {
      'title': 'Umazing',
      'subtitle':
          'A full-fledged e-commerce app providing users with a clean UI, secure payments, and smooth checkout experience.',
    },
    {
      'title': 'Visual Fraction Calculator',
      'subtitle':
          'An educational math app designed to help students learn and visualize fractions easily.',
    },
    {
      'title': 'Rafael',
      'subtitle':
          'A management app for small organizations to streamline tasks and improve productivity.',
    },
    {
      'title': 'FAMS',
      'subtitle':
          'A field activity management system for monitoring teams and tracking daily field operations.',
    },
    {
      'title': 'BargainX',
      'subtitle':
          'A buying-and-selling platform for a diverse range of categories, offering secure payments and easy listings.',
    },
    {
      'title': 'Salamy',
      'subtitle':
          'An Islamic app for Quran reading, salat timings, and community engagement.',
    },
    {
      'title': 'ohReady',
      'subtitle':
          'A food delivery app offering nearby restaurants, menu browsing, and real-time order tracking.',
    },
    {
      'title': 'InstaCalm Anxiety',
      'subtitle':
          'An anxiety treatment app created by a US-based therapist, providing CBT sessions and mindfulness tools.',
    },
    {
      'title': 'Funky',
      'subtitle':
          'A music and social app enabling creators to upload, share, and monetize their original tracks.',
    },
    {
      'title': 'Roshi Career',
      'subtitle':
          'A recruitment app allowing users to build CVs and find job opportunities easily.',
    },
    {
      'title': 'ohReady Admin',
      'subtitle':
          'The admin panel of the ohReady food delivery app for managing orders and drivers.',
    },
    {
      'title': 'Fittech',
      'subtitle':
          'A fitness app for athletes and trainers to monitor workouts, track performance, and share progress.',
    },
    {
      'title': 'Ping',
      'subtitle':
          'A social app facilitating local friendships and networking using real-time geolocation.',
    },
    {
      'title': 'AirTomeRestaurant',
      'subtitle':
          'A restaurant application enabling table reservations and digital menu browsing.',
    },
  ];
  final List<Map<String, String>> projects3 = [
    {
      'title': 'IQRA Quran App',
      'subtitle':
          'A digital Quran app offering tafseer, prayer timings, Islamic content, and offline access.',
    },
    {
      'title': 'Reverse Disease',
      'subtitle':
          'A health-tracking app focusing on improving diet, sleep, and fitness for long-term wellness.',
    },
    {
      'title': 'Amici',
      'subtitle':
          'An event-booking app simplifying reservations and guest management.',
    },
    {
      'title': 'United Proposal',
      'subtitle':
          'A matchmaking app designed for proposals and long-term relationships with secure chat features.',
    },
    {
      'title': 'PricePro',
      'subtitle':
          'A product comparison app showing price variations across multiple stores.',
    },
    {
      'title': 'MyCash',
      'subtitle':
          'A personal finance app designed to track income, expenses, and budgeting efficiently.',
    },
    {
      'title': 'Flavourz Restaurant',
      'subtitle':
          'An online restaurant ordering app with real-time tracking and reviews.',
    },
    {
      'title': 'Tritt',
      'subtitle':
          'A social chat app similar to TrueCaller, integrating messaging and contact management.',
    },
    {
      'title': 'LockSmith Guru',
      'subtitle':
          'An app for locksmiths to manage jobs, clients, and payments in one place.',
    },
    {
      'title': 'EkCabFare',
      'subtitle':
          'A taxi-booking app connecting users with nearby drivers and providing instant fare estimates.',
    },
    {
      'title': 'Certainli.se',
      'subtitle':
          'A web platform specializing in modern electronic components and product lifecycle management.',
    },
    {
      'title': 'Reverse Disease',
      'subtitle':
          'A health-tracking app focusing on improving diet, sleep, and fitness for long-term wellness.',
    },
    {
      'title': 'Amici',
      'subtitle':
          'An event-booking app simplifying reservations and guest management.',
    },
    {
      'title': 'United Proposal',
      'subtitle':
          'A matchmaking app designed for proposals and long-term relationships with secure chat features.',
    },
    {
      'title': 'PricePro',
      'subtitle':
          'A product comparison app showing price variations across multiple stores.',
    },
    {
      'title': 'MyCash',
      'subtitle':
          'A personal finance app designed to track income, expenses, and budgeting efficiently.',
    },
    {
      'title': 'Flavourz Restaurant',
      'subtitle':
          'An online restaurant ordering app with real-time tracking and reviews.',
    },
    {
      'title': 'Tritt',
      'subtitle':
          'A social chat app similar to TrueCaller, integrating messaging and contact management.',
    },
    {
      'title': 'LockSmith Guru',
      'subtitle':
          'An app for locksmiths to manage jobs, clients, and payments in one place.',
    },
    {
      'title': 'EkCabFare',
      'subtitle':
          'A taxi-booking app connecting users with nearby drivers and providing instant fare estimates.',
    },
  ];
  final List<Map<String, String>> projects4 = [
    {
      'title': 'Certainli.se',
      'subtitle':
          'A web platform specializing in modern electronic components and product lifecycle management.',
    },
    {
      'title': 'FemClinic',
      'subtitle':
          'A healthcare platform providing hormone and reproductive health consultations for women.',
    },
    {
      'title': 'Globe',
      'subtitle':
          'A global MCO website offering user interaction results in data visualization and impact analysis.',
    },
    {
      'title': 'Globe Deployment',
      'subtitle':
          'A deployment version of the Globe website for managing user analytics and scalability.',
    },
    {
      'title': 'Hp Appen',
      'subtitle':
          'An MCO web platform designed for efficient management and professional collaboration.',
    },
    {
      'title': 'Hp Appen Production',
      'subtitle':
          'A production version of the Hp Appen platform focused on live deployment and optimization.',
    },
  ];
  final List<Map<String, String>> coreSkill = [
    {
      'title': 'Flutter & Dart  ',
      'subtitle': '- Cross-Platform Development, iOS & Android',
    },
    {
      'title': 'Firebase Suite ',
      'subtitle': '- Auth, Firestore, Storage, Cloud Functions, Messaging',
    },
    {
      'title': 'Backend Development ',
      'subtitle': ' - Node.js, Laravel, REST, GraphQL, Express.js',
    },
    {
      'title': 'State Management',
      'subtitle': '  - Provider, Riverpod, BLoC, GetX, Cubit',
    },
    {
      'title': 'DevOps & Deployment ',
      'subtitle':
          ' - CI/CD, Docker, Kubernetes, GitHub Actions, Bitbucket Pipelines, App Store / Play Store Deployment',
    },
    {
      'title': 'Al & ML Integration  ',
      'subtitle': '- TensorFlow Lite, Firebase ML Kit, OpenAI APIs',
    },
    {'title': 'Databases', 'subtitle': ' -MySQL, PostgreSQL, MongoDB, SQLite'},
    {
      'title': 'Version Control',
      'subtitle': '  - Git, GitHub, GitLab, Bitbucket',
    },
    {
      'title': 'Project Tools ',
      'subtitle': '- Jira, Trello, ClickUp, Agile/Scrum',
    },
  ];

  final List<String> skills = [
    'Auth',
    'Firestore',
    'Storage',
    'Cloud Functions',
    'Messaging',
    'Node.js',
    'Laravel',
    'REST',
    'GraphQL',
    'Express.js',
    'Provider',
    'Riverpod',
    'BLoC',
    'GetX',
    'Cubit',
    'CI/CD',
    'Docker',
    'Kubernetes',
    'GitHub Actions',
    'Bitbucket Pipelines',
    'TensorFlow Lite',
    'Firebase ML Kits',
    'OpenAI API',
    'MySQL',
    'PostgreSQL',
    'MongoDB',
    'SQLite',
    'GitHub',
    'GitLab',
    'Bitbucket',
    'Git',
    'Jira',
    'Trello',
    'ClickUp',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Column(
        children: [
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                height: 100,
                                width: 100,
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.black),
                                  borderRadius: BorderRadius.circular(100),
                                  image: DecorationImage(
                                    image: AssetImage("images/rs.png"),
                                  ),
                                ),
                              ),
                              SizedBox(width: 10),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Text(
                                    nameLine1,
                                    style: const TextStyle(
                                      color: Colors.black,
                                      fontSize: 30,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  Text(
                                    "Senior Flutter Developer",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),

                          const SizedBox(height: 15),
                          Container(
                            height: 1,
                            width: double.infinity,
                            color: Color(0xff9C8B85),
                          ),
                          SizedBox(height: 10),
                          const Text(
                            'SKILLS',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ...List.generate((skills.length / 3).ceil(), (
                                rowIndex,
                              ) {
                                final start = rowIndex * 3;
                                final end = (start + 3 < skills.length)
                                    ? start + 3
                                    : skills.length;
                                final rowItems = skills.sublist(start, end);

                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 6),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: rowItems.map((skill) {
                                      return Expanded(
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            const Text(
                                              '• ',
                                              style: TextStyle(fontSize: 13),
                                            ),
                                            Expanded(
                                              child: Text(
                                                skill.trim(),
                                                style: const TextStyle(
                                                  fontSize: 13,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    }).toList(),
                                  ),
                                );
                              }),
                            ],
                          ),
                          const SizedBox(height: 15),
                          Container(
                            height: 1,
                            width: double.infinity,
                            color: Color(0xff9C8B85),
                          ),
                          SizedBox(height: 10),

                          const Text(
                            'EXPERIENCE',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          const SizedBox(height: 6),
                          ...experience.map(
                            (exp) => Padding(
                              padding: const EdgeInsets.only(
                                bottom: 10,
                                top: 4,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    exp['role']!,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Text(
                                    '${exp['company']} (${exp['period']})',
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                  const SizedBox(height: 4),
                                  ...((exp['bullets'] as List<String>).map(
                                    (b) => Text(
                                      '• $b',
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                  )),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 15),
                          Container(
                            height: 1,
                            width: double.infinity,
                            color: Color(0xff9C8B85),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'PROJECTS',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          const SizedBox(height: 6),
                          ...projects.map(
                            (p) => Padding(
                              padding: const EdgeInsets.only(bottom: 6, top: 2),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    p['title']!,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Text(
                                    p['subtitle']!,
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          ...projects2.map(
                            (p) => Padding(
                              padding: const EdgeInsets.only(bottom: 6, top: 2),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    p['title']!,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Text(
                                    p['subtitle']!,
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          ...projects3.map(
                            (p) => Padding(
                              padding: const EdgeInsets.only(bottom: 6, top: 2),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    p['title']!,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Text(
                                    p['subtitle']!,
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(height: 15),
                          Container(
                            height: 1,
                            width: double.infinity,
                            color: Color(0xff9C8B85),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'CORE SKILLS',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          const SizedBox(height: 6),

                          ...coreSkill.map(
                            (p) => Padding(
                              padding: const EdgeInsets.only(bottom: 6, top: 2),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    p['subtitle']!,
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 50),
                        ],
                      ),
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(14),
                  child: SingleChildScrollView(
                    child: Container(
                      padding: EdgeInsets.only(top: 40, left: 30, right: 20),
                      margin: EdgeInsets.all(20),
                      color: Color(0xff0D2742),
                      // height: 800,
                      width: 200,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            email,
                            style: TextStyle(color: Colors.white, fontSize: 10),
                          ),
                          SizedBox(height: 4),
                          Text(
                            phone,
                            style: TextStyle(color: Colors.white, fontSize: 10),
                          ),
                          SizedBox(height: 4),
                          Text(
                            linkedIn,
                            style: TextStyle(color: Colors.white, fontSize: 10),
                          ),
                          SizedBox(height: 10),
                          Divider(color: Colors.white, thickness: 2),
                          Text(
                            "EDUCATION",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            "$education",
                            style: TextStyle(color: Colors.white, fontSize: 9),
                          ),
                          SizedBox(height: 10),
                          Divider(color: Colors.white, thickness: 2),
                          Text(
                            "Certifications",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            "Google Analytics",
                            style: TextStyle(color: Colors.white, fontSize: 9),
                          ),
                          SizedBox(height: 4),
                          Text(
                            "Advanced Marketing",
                            style: TextStyle(color: Colors.white, fontSize: 9),
                          ),
                          SizedBox(height: 16),
                          Divider(color: Colors.white, thickness: 2),
                          SizedBox(height: 6),
                          Text(
                            "Awards",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            "Things Right | 2015\n\nAward for Excellence",
                            style: TextStyle(color: Colors.white, fontSize: 9),
                          ),
                          // SizedBox(height: 16),
                          // Divider(color: Colors.white, thickness: 2),
                          // SizedBox(height: 6),
                          // Text(
                          //   "Portfolio",
                          //   style: TextStyle(
                          //     fontWeight: FontWeight.bold,
                          //     color: Colors.white,
                          //   ),
                          // ),
                          // SizedBox(height: 6),
                          // Text(
                          //   "www.myportfolio.com",
                          //   style: TextStyle(color: Colors.white, fontSize: 9),
                          // ),

                          // SizedBox(height: 10),
                          // Divider(color: Colors.white, thickness: 2),
                          // SizedBox(height: 16),

                          // Text(
                          //   "Languages",
                          //   style: TextStyle(
                          //     fontWeight: FontWeight.bold,
                          //     color: Colors.white,
                          //   ),
                          // ),
                          // SizedBox(height: 5),
                          // for (var l in languages1)
                          //   Text(
                          //     ". $l",
                          //     style: TextStyle(
                          //       color: Colors.white,
                          //       fontSize: 10,
                          //     ),
                          //   ),
                          // SizedBox(height: 30),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: ElevatedButton(
              onPressed: _createPdfAndPrint,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
              child: const Text(
                'Generate PDF',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ✅ PDF GENERATION

  Future<void> _createPdfAndPrint() async {
    final image = (await rootBundle.load('images/rs.png')).buffer.asUint8List();
    final pdf = pw.Document();

    // Fonts
    final pw.Font ttf = await PdfGoogleFonts.openSansRegular();
    final pw.Font ttfBold = await PdfGoogleFonts.openSansBold();

    // ---- SIDEBAR ----

    pw.Widget buildSidebar({bool includeInfo = false}) {
      return pw.Container(
        padding: pw.EdgeInsets.only(top: 40, left: 20, right: 20),
        color: PdfColor.fromHex("#0C2742"),
        width: 200,
        child: includeInfo
            ? pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    "Contact Info",
                    style: pw.TextStyle(
                      fontSize: 15,
                      font: pw.Font.timesBold(),
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.white,
                    ),
                  ),
                  pw.SizedBox(height: 5),

                  pw.Text(
                    phone,
                    style: pw.TextStyle(
                      font: ttfBold,
                      fontSize: 10,
                      color: PdfColors.white,
                    ),
                  ),
                  pw.Text(
                    email,
                    style: pw.TextStyle(
                      font: ttfBold,
                      fontSize: 10,
                      color: PdfColors.white,
                    ),
                  ),
                  pw.Text(
                    linkedIn,
                    style: pw.TextStyle(
                      font: ttfBold,
                      fontSize: 10,
                      color: PdfColors.white,
                    ),
                  ),
                  pw.SizedBox(height: 10),
                  pw.Divider(height: 2, color: PdfColors.white),
                  pw.SizedBox(height: 10),
                  pw.Text(
                    'EDUCATION',
                    style: pw.TextStyle(
                      font: pw.Font.timesBold(),
                      fontSize: 15,
                      color: PdfColors.white,
                    ),
                  ),
                  pw.SizedBox(height: 6),

                  // 🔹 Added padding around education section
                  pw.Padding(
                    padding: pw.EdgeInsets.symmetric(horizontal: 5),
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        ...education.map(
                          (edu) => pw.Padding(
                            padding: const pw.EdgeInsets.only(
                              bottom: 6,
                              right: 0,
                            ),
                            child: pw.Column(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              children: [
                                pw.Text(
                                  '${edu['degree']}',
                                  style: pw.TextStyle(
                                    fontSize: 9,
                                    font: ttfBold,
                                    color: PdfColors.white,
                                  ),
                                ),
                                pw.Text(
                                  '${edu['institution']}',
                                  style: pw.TextStyle(
                                    fontSize: 9,
                                    font: ttfBold,
                                    color: PdfColors.white,
                                  ),
                                ),
                                pw.Text(
                                  '${edu['period']}',
                                  style: pw.TextStyle(
                                    fontSize: 9,
                                    font: ttf,
                                    color: PdfColors.white,
                                  ),
                                ),
                                ...((edu['details'] as List<String>).map(
                                  (b) => pw.Padding(
                                    padding: pw.EdgeInsets.only(right: 14),
                                    child: pw.Row(
                                      mainAxisAlignment:
                                          pw.MainAxisAlignment.start,
                                      children: [
                                        pw.Text(
                                          '• ',
                                          style: pw.TextStyle(
                                            font: ttf,
                                            fontSize: 9,
                                            color: PdfColors.white,
                                          ),
                                        ),
                                        pw.Expanded(
                                          child: pw.Text(
                                            '$b',
                                            style: pw.TextStyle(
                                              font: ttf,
                                              fontSize: 9,
                                              color: PdfColors.white,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  pw.SizedBox(height: 10),
                  pw.Divider(height: 2, color: PdfColors.white),
                  pw.SizedBox(height: 10),
                  pw.Text(
                    "Certifications",
                    style: pw.TextStyle(
                      font: pw.Font.timesBold(),
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.white,
                    ),
                  ),
                  pw.SizedBox(height: 6),
                  pw.Text(
                    "Google Analytics",
                    style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
                  ),
                  pw.SizedBox(height: 4),
                  pw.Text(
                    "Advanced Marketing",
                    style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
                  ),
                  pw.SizedBox(height: 10),
                  pw.Divider(height: 2, color: PdfColors.white),
                  pw.SizedBox(height: 10),
                  pw.Text(
                    "Awards",
                    style: pw.TextStyle(
                      font: pw.Font.timesBold(),
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.white,
                    ),
                  ),
                  pw.SizedBox(height: 6),
                  pw.Text(
                    "Things Right | 2015\n\nAward for Excellence",
                    style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
                  ),
                  pw.SizedBox(height: 10),
                  pw.Divider(height: 2, color: PdfColors.white),
                  pw.SizedBox(height: 10),
                  pw.Text(
                    "Portfolio",
                    style: pw.TextStyle(
                      font: pw.Font.timesBold(),
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.white,
                    ),
                  ),
                  pw.SizedBox(height: 6),
                  pw.Text(
                    "www.myportfolio.com",
                    style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
                  ),
                  pw.SizedBox(height: 10),
                  pw.Divider(height: 2, color: PdfColors.white),
                  pw.SizedBox(height: 10),
                  pw.Text(
                    "Languages",
                    style: pw.TextStyle(
                      font: pw.Font.timesBold(),
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.white,
                    ),
                  ),
                  pw.SizedBox(height: 6),
                  pw.Text(
                    ". English - Native\n\n. Urdu - Fluent",
                    style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
                  ),
                  pw.SizedBox(height: 10),
                  pw.Divider(height: 2, color: PdfColors.white),
                  pw.SizedBox(height: 10),
                  pw.Text(
                    "Hobbies",
                    style: pw.TextStyle(
                      font: pw.Font.timesBold(),
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.white,
                    ),
                  ),
                  pw.SizedBox(height: 6),
                  pw.Text(
                    ". Reading\n\n. Running\n\n. Surfing",
                    style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
                  ),
                ],
              )
            : pw.Container(), // 🔹 Empty black sidebar on other pages
      );
    }

    // ---- PAGE BUILDER ----
    pw.Widget buildPage({
      required pw.Widget content,
      bool includeInfo = false,
    }) {
      return pw.Container(
        width: double.infinity,
        child: pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.end,
          children: [
            pw.SizedBox(width: 12),
            pw.Expanded(child: content),
            buildSidebar(includeInfo: includeInfo),
          ],
        ),
      );
    }

    // ---------------- PAGE 1 ----------------
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: pw.EdgeInsets.zero,
        build: (context) => buildPage(
          includeInfo: true,
          content: pw.Padding(
            padding: const pw.EdgeInsets.all(12),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.SizedBox(height: 20),
                pw.Row(
                  children: [
                    pw.Container(
                      height: 100,
                      width: 100,
                      decoration: pw.BoxDecoration(
                        border: pw.Border.all(),
                        borderRadius: pw.BorderRadius.circular(50),
                        image: pw.DecorationImage(image: pw.MemoryImage(image)),
                      ),
                    ),
                    pw.SizedBox(width: 20, height: 10),
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      mainAxisAlignment: pw.MainAxisAlignment.start,
                      children: [
                        pw.Text(
                          nameLine1,
                          style: pw.TextStyle(
                            font: pw.Font.timesBold(),
                            fontSize: 30,
                            color: PdfColors.black,
                          ),
                        ),
                        pw.Text(
                          "Senior Flutter Developer",
                          style: pw.TextStyle(
                            font: ttfBold,
                            fontSize: 12,
                            color: PdfColors.black,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                pw.SizedBox(height: 15),

                pw.Text(
                  summary,
                  style: pw.TextStyle(
                    font: pw.Font.times(),
                    fontSize: 10,
                    color: PdfColors.black,
                  ),
                ),

                pw.SizedBox(height: 10),
                pw.Divider(height: 2, color: PdfColor.fromHex("#0C2742")),
                pw.SizedBox(height: 10),
                pw.Text(
                  'SkILLS & STRENGHT',
                  style: pw.TextStyle(font: pw.Font.timesBold(), fontSize: 15),
                ),
                pw.SizedBox(height: 9),

                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.SizedBox(height: 6),
                    ...List.generate((skills.length / 3).ceil(), (rowIndex) {
                      final start = rowIndex * 3;
                      final end = (start + 3 < skills.length)
                          ? start + 3
                          : skills.length;
                      final rowItems = skills.sublist(start, end);

                      return pw.Padding(
                        padding: const pw.EdgeInsets.only(bottom: 4),
                        child: pw.Row(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: rowItems.map((skill) {
                            return pw.Expanded(
                              child: pw.Row(
                                crossAxisAlignment: pw.CrossAxisAlignment.start,
                                children: [
                                  pw.Text(
                                    '• ',
                                    style: pw.TextStyle(
                                      font: ttf,
                                      fontSize: 10,
                                    ),
                                  ),
                                  pw.Expanded(
                                    child: pw.Text(
                                      skill.trim(),
                                      style: pw.TextStyle(
                                        font: pw.Font.times(),
                                        fontSize: 10,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                      );
                    }),
                  ],
                ),

                // pw.SizedBox(height: 10),
                pw.Divider(height: 2, color: PdfColor.fromHex("#0C2742")),
                pw.SizedBox(height: 10),

                pw.Text(
                  'EXPERIENCE',
                  style: pw.TextStyle(font: pw.Font.timesBold(), fontSize: 15),
                ),
                pw.SizedBox(height: 6),
                ...experience.map(
                  (exp) => pw.Padding(
                    padding: const pw.EdgeInsets.only(bottom: 6),
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          exp['role']!,
                          style: pw.TextStyle(
                            font: pw.Font.timesBold(),
                            fontSize: 11,
                          ),
                        ),
                        pw.SizedBox(height: 3),

                        pw.Text(
                          ' ${exp['period']}',
                          style: pw.TextStyle(fontSize: 9, font: ttfBold),
                        ),

                        ...((exp['bullets'] as List<String>).map(
                          (b) => pw.Row(
                            children: [
                              pw.Text(
                                '•',
                                style: pw.TextStyle(font: ttf, fontSize: 9),
                              ),
                              pw.Text(
                                ' $b',
                                style: pw.TextStyle(font: ttf, fontSize: 9),
                              ),
                            ],
                          ),
                        )),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    // ---------------- PAGE 2 ----------------
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: pw.EdgeInsets.zero,
        build: (context) => buildPage(
          includeInfo: false,
          content: pw.Padding(
            padding: const pw.EdgeInsets.all(12),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                ...experience2.map(
                  (exp1) => pw.Padding(
                    padding: const pw.EdgeInsets.only(bottom: 6),
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          exp1['role']!,
                          style: pw.TextStyle(
                            font: pw.Font.timesBold(),
                            fontSize: 11,
                          ),
                        ),
                        pw.SizedBox(height: 3),

                        pw.Text(
                          ' ${exp1['period']}',
                          style: pw.TextStyle(fontSize: 9, font: ttfBold),
                        ),
                        pw.SizedBox(height: 3),

                        ...((exp1['bullets'] as List<String>).map(
                          (b) => pw.Row(
                            children: [
                              pw.Text(
                                '•',
                                style: pw.TextStyle(font: ttf, fontSize: 9),
                              ),
                              pw.Text(
                                ' $b',
                                style: pw.TextStyle(font: ttf, fontSize: 9),
                              ),
                            ],
                          ),
                        )),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    // ---------------- PAGE 3 ----------------
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: pw.EdgeInsets.zero,
        build: (context) => buildPage(
          includeInfo: false,
          content: pw.Padding(
            padding: const pw.EdgeInsets.all(12),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                ...experience3.map(
                  (exp1) => pw.Padding(
                    padding: const pw.EdgeInsets.only(bottom: 6),
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          exp1['role']!,
                          style: pw.TextStyle(
                            font: pw.Font.timesBold(),
                            fontSize: 11,
                          ),
                        ),
                        pw.SizedBox(height: 3),

                        pw.Text(
                          ' ${exp1['period']}',
                          style: pw.TextStyle(fontSize: 9, font: ttfBold),
                        ),
                        pw.SizedBox(height: 3),

                        ...((exp1['bullets'] as List<String>).map(
                          (b) => pw.Row(
                            children: [
                              pw.Text(
                                '•',
                                style: pw.TextStyle(font: ttf, fontSize: 9),
                              ),
                              pw.Text(
                                ' $b',
                                style: pw.TextStyle(font: ttf, fontSize: 9),
                              ),
                            ],
                          ),
                        )),
                      ],
                    ),
                  ),
                ),

                pw.SizedBox(height: 10),
                pw.Divider(height: 2, color: PdfColor.fromHex("#0C2742")),
                pw.SizedBox(height: 10),
                pw.Text(
                  'PROJECTS',
                  style: pw.TextStyle(font: pw.Font.timesBold(), fontSize: 15),
                ),
                pw.SizedBox(height: 6),
                ...projects.map(
                  (p) => pw.Padding(
                    padding: const pw.EdgeInsets.only(bottom: 4),
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          p['title']!,
                          style: pw.TextStyle(
                            font: pw.Font.timesBold(),
                            fontSize: 11,
                          ),
                        ),
                        pw.SizedBox(height: 3),
                        pw.Text(
                          p['subtitle']!,
                          style: pw.TextStyle(font: ttf, fontSize: 9),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    // ---------------- PAGE 4 ----------------
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: pw.EdgeInsets.zero,
        build: (context) => buildPage(
          includeInfo: false,
          content: pw.Padding(
            padding: const pw.EdgeInsets.all(12),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                ...projects2.map(
                  (p) => pw.Padding(
                    padding: const pw.EdgeInsets.only(bottom: 4),
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          p['title']!,
                          style: pw.TextStyle(
                            font: pw.Font.timesBold(),
                            fontSize: 11,
                          ),
                        ),
                        pw.SizedBox(height: 3),

                        pw.Text(
                          p['subtitle']!,
                          style: pw.TextStyle(font: ttf, fontSize: 9),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    // ---------------- PAGE 5 ----------------
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: pw.EdgeInsets.zero,
        build: (context) => buildPage(
          includeInfo: false,
          content: pw.Padding(
            padding: const pw.EdgeInsets.all(12),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                ...projects3.map(
                  (p) => pw.Padding(
                    padding: const pw.EdgeInsets.only(bottom: 4),
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          p['title']!,
                          style: pw.TextStyle(
                            font: pw.Font.timesBold(),
                            fontSize: 11,
                          ),
                        ),
                        pw.SizedBox(height: 3),

                        pw.Text(
                          p['subtitle']!,
                          style: pw.TextStyle(font: ttf, fontSize: 9),
                        ),
                      ],
                    ),
                  ),
                ),

                pw.SizedBox(height: 9),
              ],
            ),
          ),
        ),
      ),
    );

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: pw.EdgeInsets.zero,
        build: (context) => buildPage(
          includeInfo: false,
          content: pw.Padding(
            padding: const pw.EdgeInsets.all(12),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                ...projects4.map(
                  (p) => pw.Padding(
                    padding: const pw.EdgeInsets.only(bottom: 4),
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          p['title']!,
                          style: pw.TextStyle(
                            font: pw.Font.timesBold(),
                            fontSize: 11,
                          ),
                        ),
                        pw.SizedBox(height: 3),

                        pw.Text(
                          p['subtitle']!,
                          style: pw.TextStyle(font: ttf, fontSize: 9),
                        ),
                      ],
                    ),
                  ),
                ),

                pw.SizedBox(height: 10),
                pw.Divider(height: 2, color: PdfColor.fromHex("#0C2742")),
                pw.SizedBox(height: 10),

                pw.Text(
                  'CORE SKILLS',
                  style: pw.TextStyle(font: pw.Font.timesBold(), fontSize: 15),
                ),
                ...coreSkill.map(
                  (p) => pw.Padding(
                    padding: const pw.EdgeInsets.only(bottom: 4),
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          p['title']!,
                          style: pw.TextStyle(
                            font: pw.Font.timesBold(),
                            fontSize: 11,
                          ),
                        ),
                        pw.SizedBox(height: 3),

                        pw.Text(
                          p['subtitle']!,
                          style: pw.TextStyle(font: ttf, fontSize: 9),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    // ---- PRINT ----
    await Printing.layoutPdf(onLayout: (format) => pdf.save());
  }
}
