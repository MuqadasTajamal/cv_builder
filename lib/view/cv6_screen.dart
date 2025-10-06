import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class Cv6Screen extends StatelessWidget {
  const Cv6Screen({super.key});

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
                  "ARHAM SARWAR",
                  style: pw.TextStyle(
                    fontSize: 35,
                    font: pw.Font.timesBold(),
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 5),
                pw.Text(
                  "Senior Flutter Developer (Backend + AI + Deployment)",
                  style: const pw.TextStyle(fontSize: 10),
                ),
                pw.Text(
                  "+92 308 4695012",
                  style: const pw.TextStyle(fontSize: 10),
                ),
                pw.Text(
                  "arhamsarwar786@gmail.com",
                  style: const pw.TextStyle(fontSize: 10),
                ),
                pw.Text(
                  " Linkedin/arham-sarwar-a1b56b176",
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
                  "Senior Flutter Developer with 6+ years of experience in mobile app development, backend integration, and clouddeployment. Skilled in Flutter, Firebase, CI/CD, and DevOps, with expertise in backend systems and Al solutions.Passionate about building scalable, high-quality applications that drive innovation.",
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
                  school: "Bachelors in Information Technology",
                  location: "University of Punjab Lahore",
                  date: "2019-2023",
                  detail: "Bachelor of Computer Science (BSCS)",
                ),
                _buildEduEntry(
                  school: "Fs.c Pre-Engineering",
                  location: "Islamia College, Lahore",
                  date: "2016-2019",
                  detail: "Intermediate in Science (ICS)",
                ),
                _buildEduEntry(
                  school: "Matric",
                  location: "Islamia High School, Lahore",
                  date: "2014-2016",
                  detail:
                      "10 GCSEs including Maths (A), Business Studies (B), ICT (C)",
                ),
                pw.SizedBox(height: 10),

                _buildSectionTitle("Experience"),
                pw.Container(
                  height: 2,
                  width: double.infinity,
                  color: PdfColors.black,
                ),
                pw.SizedBox(height: 10),
                _buildJobEntry(
                  title:
                      "Full Stack Developer (Flutter + Backend + Deployments) [Promoted]",
                  location: "SecureHops www.securehops.com",
                  date: "Sept 2023- Jan 2025",
                  description:
                      "Developed cross-platform mobile apps using Flutter and Firebase.\nIntegrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.\n. Implemented CI/CD pipelines and cloud deployments (AWS/GCP).\nPromoted for delivering high-quality solutions and mentoring junior developers.",
                ),
                _buildJobEntry(
                  title: "Team Lead (Flutter + Backend) [Promoted]",
                  location: "SecureHops | www.securehops.com",
                  date: "Jan 2023 - Jan 2025",
                  description:
                      "Developed cross-platform mobile apps using Flutter and Firebase.\n Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.\nImplemented CI/CD pipelines and cloud deployments (AWS/GCP).\nPromoted for delivering high-quality solutions and mentoring junior developers.",
                ),
                _buildJobEntry(
                  title: "Senior Flutter Developer + Backend [Promoted]",
                  location: "SecureHops | www.securehops.com",
                  date: "July 2022 - Jan 2025",
                  description:
                      "Developed cross-platform mobile apps using Flutter and Firebase.\nIntegrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.\n Implemented CI/CD pipelines and cloud deployments (AWS/GCP).\nPromoted for delivering high-quality solutions and mentoring junior developers.",
                ),
                _buildJobEntry(
                  title: "Flutter Developer",
                  location: "TYDIUP LIMITED",
                  date: "April 2024 - Sept 2025",
                  description:
                      "Designed and developed a mobile app to connect customers with on-demand cleaning services across the UK.\n Implemented user-friendly booking, scheduling, and service management features.\n Built secure payment and customer profile modules to streamline the service process",
                ),
                _buildJobEntry(
                  title: "Flutter Developer",
                  location: "Salamgram.inc",
                  date: "AMar 2019-Jan 2025",
                  description:
                      "As a Flutter Developer, Contributing to the success of Salamly: Muslim Daily App a comprehensive app for\nMuslimes with 50K + download\nDeveloped features for daily daily prayers, Quran and Islamic tools to enhance user engagement\nPlayed a key role in achieving over 50,000 downloads through optimized performance and user-focused updates",
                ),
                _buildJobEntry(
                  title: "Flutter Developer",
                  location: "Fiverr | Upwork",
                  date: "April 2020 - Sept 2022",
                  description:
                      "Worked as a Freelance Flutter Developer on Fiverr, Upwork delivering high quality flutter and backend solutions.\n.Completed diverse projects with a focus on mobile apps, APIs, and scalable backend systems\n. Maintained a Strong reputation through timely delivery, attention to detail, and excellent client communication\n.Helped clients achieve their goals with tailored, innovative solutions",
                ),

                _buildJobEntry(
                  title: "Flutter Developer",
                  location: "Sendsorta",
                  date: "Sept 2024- Dec 2024",
                  description:
                      "Delivered high-quality solutions with strong technical expertise, ensuring tasks of any size were completed\nefficiently.\nApplied leadership skills to manage projects holistically and drive team success.\nContributed proactively by suggesting innovative ideas beyond assigned tickets.\nRecognized for being a reliable asset to teams and projects in Flutter/FlutterFlow development.",
                ),
                _buildJobEntry(
                  title: "Flutter Developer",
                  location: "WeTeach",
                  date: "Dec 2024 - Present",
                  description:
                      "Developed and launched an app with 5K+ downloads and a 12+ content rating.\n. Built a platform enabling users to sign up and earn by sharing their knowledge and skills.\nIntegrated features for learners to hire experts for quick professional guidance.\nDesigned solutions that help users solve problems efficiently and gain the right direction.",
                ),
                _buildJobEntry(
                  title: "CTO & Flutter Developer",
                  location: "Harry Clark",
                  date: "",
                  description:
                      "Currently working as a CTO & Senior Flutter Developer for an Islamic App, Wirdbook, with over 10,000 downloads\n. Built and maintained core features using Flutter and APIs, improving load times 70% and boosting user retension\n.Fouced on delivering a spiritually enriching experience with design and innovative features\n.Achieved 10K+ downloads through robust performance, user engagement and continuous updates",
                ),
                _buildJobEntry(
                  title: "CTO & Flutter Developer",
                  location: "Griot Connects",
                  date: "",
                  description:
                      "Developed a mobile app for users to buy and sell eBooks online.\nImplemented secure authentication, payment integration, and digital library management.\nEnabled easy upload, search, and purchase of eBooks with a smooth user experience.\nBuilt a scalable FlutterFlow-based solution to support growing user and content needs.",
                ),
                _buildJobEntry(
                  title: "CTO & Flutter Developer",
                  location: "IQRA QURAN APP",
                  date: "",
                  description:
                      "Led the development of the IQRA Quran App, providing offline access to the Holy Quran.\nDirected the technical strategy and architecture to ensure scalability, security, and smooth user experience.\nFocused on ease of use, designing an intuitive interface for seamless navigation of Surahs and Juz.\nOversaw end-to-end development, ensuring the app met high performance and accessibility standards.",
                ),
                _buildJobEntry(
                  title: "CTO & Flutter Developer",
                  location: "JoinCircleUp",
                  date: "",
                  description:
                      " Developed a Flutter mobile app for students to find jobs.\nBuilt Flutter web panels for employers to post jobs and admins to manage features.\n Managed the end-to-end development and deployment of the platform",
                ),
                _buildJobEntry(
                  title: "Senior Flutter & Backend Developer",
                  location: "OnPlo",
                  date: "",
                  description:
                      "Built a secure all-in-one platform with chat, storage, jobs, accounts, and payments.\nDeveloped the Flutter mobile app and NestJS backend for scalability and security.\nDelivered a unified digital solution under one roof",
                ),
                _buildJobEntry(
                  title: "Senior Developer",
                  location: "OnPlo",
                  date: "",
                  description:
                      "Developed the Umazing eCommerce app with seamless product browsing and purchasing features.\nBuilt a scalable Flutter solution ensuring smooth UI/UXand secure transactions.\nContributed to the end-to-end development and deployment of the app.",
                ),
                _buildJobEntry(
                  title: "Senior Developer",
                  location: "NubesSIM",
                  date: "",
                  description:
                      "Developed the Nubes app for online eSIM purchase and global usage.\nImplemented secure transactions, account management, and eSIM activation ",
                ),

                _buildSectionTitle("CORE SKILLS"),
                pw.Container(
                  height: 2,
                  width: double.infinity,
                  color: PdfColors.black,
                ),
                pw.SizedBox(height: 10),
                _buildEduEntry(
                  school: "Flutter & Dart ",
                  location: "",
                  date: "",
                  detail: "- Cross-Platform Development, iOS & Android",
                ),
                _buildEduEntry(
                  school: "Firebase Suite ",
                  location: "",
                  date: "",
                  detail:
                      "- Auth, Firestore, Storage, Cloud Functions, Messaging",
                ),
                _buildEduEntry(
                  school: "Backend Development  ",
                  location: "",
                  date: "",
                  detail: "- Node.js, Laravel, REST, GraphQL, Express.js",
                ),
                _buildEduEntry(
                  school: "State Management  ",
                  location: "",
                  date: "",
                  detail: "- Provider, Riverpod, BLoC, GetX, Cubit",
                ),
                _buildEduEntry(
                  school: "DevOps & Deployment   ",
                  location: "",
                  date: "",
                  detail:
                      "-  CI/CD, Docker, Kubernetes, GitHub Actions, Bitbucket Pipelines, App Store / Play Store Deployment",
                ),
                _buildEduEntry(
                  school: "Al & ML Integration",
                  location: "",
                  date: "",
                  detail: "- TensorFlow Lite, Firebase ML Kit, OpenAI APIs",
                ),
                _buildEduEntry(
                  school: "Databases ",
                  location: "",
                  date: "",
                  detail: "- MySQL, PostgreSQL, MongoDB, SQLite",
                ),
                _buildEduEntry(
                  school: "Version Control  ",
                  location: "",
                  date: "",
                  detail: "- Git, GitHub, GitLab, Bitbucket",
                ),
                _buildEduEntry(
                  school: "Project Tools ",
                  location: "",
                  date: "",
                  detail: "- Jira, Trello, ClickUp, Agile/Scrum",
                ),
                pw.SizedBox(height: 10),

                _buildSectionTitle("SkILLS"),
                pw.Container(
                  height: 2,
                  width: double.infinity,
                  color: PdfColors.black,
                ),
                pw.SizedBox(height: 10),
                _buildJobEntry(
                  title: "FPush Notifications (FCM, APNs)",
                  location: "",
                  date: "",
                  description: "",
                ),
                _buildJobEntry(
                  title: "Firebase Suite ",
                  location: "",
                  date: "",
                  description:
                      " Auth, Firestore, Storage, Cloud Functions, Messaging",
                ),
                _buildJobEntry(
                  title: "Backend Development  ",
                  location: "",
                  date: "",
                  description: "- Node.js, Laravel, REST, GraphQL, Express.js",
                ),
                _buildJobEntry(
                  title: "State Management",
                  location: "",
                  date: "",
                  description: "- Provider, Riverpod, BLoC, GetX, Cubit",
                ),
                _buildJobEntry(
                  title: "DevOps & Deployment",
                  location: "",
                  date: "",
                  description:
                      "- CI/CD, Docker, Kubernetes, GitHub Actions, Bitbucket Pipelines",
                ),
                _buildJobEntry(
                  title: "Al & ML Integration ",
                  location: "",
                  date: "",
                  description: "-TensorFlow Lite, Firebase ML Kit, OpenAl APIs",
                ),
                _buildJobEntry(
                  title: "Databases",
                  location: "",
                  date: "",
                  description: "-MySQL, PostgreSQL, MongoDB, SQLite",
                ),
                _buildJobEntry(
                  title: "Version Control ",
                  location: "",
                  date: "",
                  description: "-Git, GitHub, GitLab, Bitbucket",
                ),
                _buildJobEntry(
                  title: "Project Tools ",
                  location: "",
                  date: "",
                  description: "-Jira, Trello, ClickUp, Agile/Scrum",
                ),
                pw.SizedBox(height: 10),

                _buildSectionTitle("PROJECT"),
                pw.Container(
                  height: 2,
                  width: double.infinity,
                  color: PdfColors.black,
                ),
                pw.SizedBox(height: 10),
                pw.Text(
                  "Mobile Applications",
                  style: pw.TextStyle(fontSize: 14, color: PdfColors.amber),
                ),
                pw.SizedBox(height: 10),

                _buildJobEntry(
                  title: "Sendsorta",
                  location: "",
                  date: "Complete Functional App",
                  description:
                      "SENDSORTA is a dedicated parent-carer app that providespersonalized guidance, 24/7 support, and expert-ledresources for raising children with special needs.It empowers families with tools to manage education, care,and development in an accessible and holistic way.",
                ),
                _buildJobEntry(
                  title: "Griot Connects",
                  location: "",
                  date: "Complete Functional App",
                  description:
                      "Griot Connects is an online platform to sell and purchase eBooks with ease, bringing authors and readers together in one place. It empowers storytellers to share their works globally while while giving readers instant access to meaningful digital content.",
                ),
                _buildJobEntry(
                  title: "CircleUp",
                  location: "",
                  date: "Complete Functional App",
                  description:
                      "The JOBs platform connects students with employment opportunities while enabling employers to post jobs easily. Built with Flutter, it features a mobile app for students and a web-based panel for employees and admins with full control and management.",
                ),
                _buildJobEntry(
                  title: "OnFekwa",
                  location: "",
                  date: "Complete Functional App",
                  description:
                      "OnFekwa is a French mobile app designed to help users discover the best nearby places based on their current location. I contributed as a Senior FlutterFlow Developer, focusing on building smooth and intuitive user experiences. The app is set to launch soon, bringing local discovery to users in France.",
                ),
                _buildJobEntry(
                  title: "Hikary",
                  location: "",
                  date: "Complete Functional App",
                  description:
                      "Hikary isa smart vehicle management app that helps users track current, past, and future maintenance schedules. It allows monitoring of vehicle condition, mileage, and overall performance from a single platform. I worked as a Senior Flutter Developer, ensuring smooth functionality and a userfriendly experience.",
                ),
                _buildJobEntry(
                  title: "Yobbalema",
                  location: "",
                  date: "Complete Functional App",
                  description:
                      "Yobbalema is an online driving app that connects customers with drivers for convenient rides. I worked as an lonic Developer (Capacitor), focusing on fixing critical issues and ensuring smooth functionality. The app is available on both Android and iOS platforms.",
                ),
                _buildJobEntry(
                  title: "Mutaqi Quran App",
                  location: "",
                  date: "Complete Functional App",
                  description:
                      "Mutaqi Quran App is a digital Quran application serving a large and growingccommunity of users. It provides easy access to the Holy Quran with featurescthat enhance the reading and learning experience. I worked in React Nativecto manage and handle the core business logic of the mobile app.",
                ),
                _buildJobEntry(
                  title: "Bissi Player",
                  location: "",
                  date: "Complete Functional App",
                  description:
                      "Bissi Player is an Africa-based streaming app that allows users to watch movies and news online using IPTV APIs. The app was built with both Pro and Lite versions to cater to different user needs. I worked as ",
                ),
                _buildJobEntry(
                  title: "Kamaee",
                  location: "",
                  date: "Complete Functional App",
                  description:
                      "Kamaee is a local Pakistani online marketplace app, inspired by platforms like Fiverr, where users can offer and hire services. It enables freelancers and clients to connect easily within the local ecosystem. I worked in React Native to manage and implement the business logic of the application. ",
                ),
                _buildJobEntry(
                  title: "WirdBook",
                  location: "",
                  date: "Complete Functional App",
                  description:
                      "The Wird Book is a spiritual guide of daily litanies rooted in Prophetic traditions, compiled by Shaykh Hazem Abughazaleh. It serves as an accessible path for seekers of God, inspired by the teachings of Imam Abulhasan Al-Shadhili. ",
                ),
                _buildJobEntry(
                  title: "WeTeachs",
                  location: "",
                  date: "Complete Functional App",
                  description:
                      "Sign up and earn by sharing your knowledge-any skill you've learned could help someone in need. If you're stuck and can't solve a problem, hire an expert for quick, professional guidance to get you on the right path.",
                ),
                _buildJobEntry(
                  title: "Nubes App",
                  location: "",
                  date: "Complete Functional App",
                  description:
                      "A seamless platform to purchase eSIMs online and use them worldwide without the hassle of physical SIM cards. It offers instant connectivity, global coverage, and easy activation for travelers and professionals.",
                ),
                _buildJobEntry(
                  title: "OnPlo",
                  location: "",
                  date: "Complete Functional App",
                  description:
                      "OnPlo is a digital ecosystem designed to keep user data and activities secure under one platform. It brings together chat, storage, jobs, accounts, and payments all in one roof. I am working as a Senior Flutter Developer and Backend NestjS Developer, building a seamless and secure experience.",
                ),
                _buildJobEntry(
                  title: "Umazing",
                  location: "",
                  date: "Complete Functional App",
                  description:
                      "Umazing is a feature-rich eCommerce app built to provide users with a seamless online shopping experience. It offers product browsing, secure payments, and smooth order management within one platform. I worked as a Senior Flutter Developer at Umazing, focusing on building a highperforming and user-friendly app.",
                ),
                _buildJobEntry(
                  title: "Visual Fraction Calculator",
                  location: "",
                  date: "Complete Functional App",
                  description:
                      "Visual Fraction Calculator is a mobile app designed to make fraction calculations easy and accessible on the go. It was developed for both Android and iOS platforms, providing a simple yet powerful tool for students and professionals. I contributed to building and refining the app to deliver accurate and user-friendly functionality.",
                ),
                _buildJobEntry(
                  title: "Rafeal",
                  location: "",
                  date: "Complete Functional App",
                  description:
                      "Rafeal is a mobile app developed for small organizations to streamline business formula calculations. It helps users analyze data and predict potential correlations for smarter decision-making. The app is designed to be efficient, accurate, and user-friendly for professional use.",
                ),
                _buildJobEntry(
                  title: "PizzaPlay",
                  location: "",
                  date: "Complete Functional App",
                  description:
                      "PizzaPlay is an Italian app that merges pizza delivery with fun in-app games for customers. I worked as a Flutter and FlutterFlow Developer, integrating dynamic games and improving delivery management.",
                ),
                _buildJobEntry(
                  title: "FAMS",
                  location: "",
                  date: "Complete Functional App",
                  description:
                      "FAMS is a live tracking app built for drivers to monitor routes and performance. I worked as a Flutter Developer, fixing major bugs and improving the real-time tracking features.",
                ),
                _buildJobEntry(
                  title: "BargainEx",
                  location: "",
                  date: "Complete Functional App",
                  description:
                      "Bargain Exchange is your ultimate platform for buying and selling, offering a diverse range of categories from electronics to fashion and collectibles",
                ),
                _buildJobEntry(
                  title: "Salamy",
                  location: "",
                  date: "Specific Sections",
                  description:
                      "Discover the ultimate Islamic app for Quran reading, Islamic quotes, and social networking.",
                ),
                _buildJobEntry(
                  title: "ohReady",
                  location: "",
                  date: "Complete Functional App",
                  description:
                      "With Oh Ready you can order food from your mobile phone in your town. OhReady will delivery your food at your door step",
                ),

                _buildJobEntry(
                  title: "InstaCalm Anxiety",
                  location: "",
                  date: "Flow Setup + Payments",
                  description:
                      "InstaCalm Anxiety Treatment app, developed by a top U.S. anxiety therapist, employs 30+ Cognitive Behavioural Hypnotherapy Sessions for instant anxiety relief.",
                ),
                _buildJobEntry(
                  title: "Funky",
                  location: "",
                  date: "Full Stack (Frontend+Backend)",
                  description:
                      "Funky is a multifaceted social media application offering modes for creators,kids, and advertisers to engage and earn",
                ),
                _buildJobEntry(
                  title: "Roshi Career",
                  location: "",
                  date: "Complete Functional App",
                  description:
                      "Roshi is a specialized career app akin to Linkedin, tailored for recruiters and job seekers, featuring a built-in CV generator for streamlined professional profile creation.",
                ),
                _buildJobEntry(
                  title: "ohReady Admin",
                  location: "",
                  date: "Complete Functional App",
                  description:
                      "With Oh Ready you can order food from your mobile phone in your town. Oh Ready will delivery your food at your door step",
                ),
                _buildJobEntry(
                  title: "Fittech",
                  location: "",
                  date: "Complete Functional App",
                  description:
                      "Fittech App, designed for gyms and Spanish speakers, is a fitness-oriented application facilitating daily fitness tracking. Tailored to enhance the workout experience, it integrates seamlessly with a focus on Spanish-language users.",
                ),
                _buildJobEntry(
                  title: "Ping",
                  location: "",
                  date: "Complete Functional App",
                  description:
                      "Ping, a dynamic social media app, facilitates local connections with features like nearby contacts, friend connections, news feeds, and posts.",
                ),
                _buildJobEntry(
                  title: "AirHomeRestaurant",
                  location: "",
                  date: "Complete Functional App",
                  description:
                      "AirHomeRestaurant is a specialized application catering to a specific restaurant, featuring a dual interface for sellers and buyers, akin to platforms like FoodPanda. It streamlines the process, showcasing a comprehensive list of food items for a seamless dining experience.",
                ),
                _buildJobEntry(
                  title: "IQRA Quran App",
                  location: "",
                  date: "Complete Functional App",
                  description:
                      "IQRA is a Quran app offering features like Quranic content, prayer times tasbeeh, and information on names of Allah and Prophet Muhammad. Designed for offline use, it provides a comprehensive resource for users seeking Quranic guidance and Islamic practices.",
                ),
                _buildJobEntry(
                  title: "Reverse Disease",
                  location: "",
                  date: "Full Stack (Frontend+Backend)",
                  description:
                      "Reverse Disease is a health tracking app that monitors fasting, steps, weight, and more, providing a comprehensive tool for users aiming to improve their overall well-being.",
                ),
                _buildJobEntry(
                  title: "Amici",
                  location: "",
                  date: "Specific Sections",
                  description:
                      "Amici App is designed to streamline the process of booking a chef for entire days to cater to your culinary needs at home.",
                ),
                _buildJobEntry(
                  title: "United Proposal",
                  location: "",
                  date: "Full Stack (Frontend+Backend)",
                  description:
                      "United Proposal is an online matchmaking platform facilitating the search for ideal life partners while also offering features like discovering wedding venues and related services. The comprehensive app includes an admin panel developed in Flutter web for efficient management and control.",
                ),
                _buildJobEntry(
                  title: "PricePro",
                  location: "",
                  date: "Specific Sections",
                  description:
                      "Application to manage menus of different branches of restaurant. Copy/ Move items across branches and set different rates.",
                ),
                _buildJobEntry(
                  title: "MyCash",
                  location: "",
                  date: "Complete Functional App",
                  description:
                      "MyCash is a no-interest loan application designed to provide easy and compassionate financial assistance to users in need, offering a user-friendly",
                ),
                _buildJobEntry(
                  title: "Flavourz Restaurant",
                  location: "",
                  date: "Complete Functional App",
                  description:
                      "Flavourz is a dedicated food application tailored for a specific restaurant, offering a seamless and specialized platform for customers to explore",
                ),
                _buildJobEntry(
                  title: "Tritt",
                  location: "",
                  date: "Complete Functional App",
                  description:
                      "Tritt is a FlutterFlow app resembling TrueCaller, with features such as SMSfetching and storage to Firestore, as well as Agora chat and call functionalities",
                ),
                _buildJobEntry(
                  title: "LockSmith Guru",
                  location: "",
                  date: "Complete Functional App",
                  description:
                      "Locksmith Guru is a specialized app designed for resolving various types of locks in Dubai, including those on cars, doors, and more",
                ),
                _buildJobEntry(
                  title: "EkCabFare",
                  location: "",
                  date: "Full Stack (Frontend+Backend)",
                  description:
                      "This app displays and compares fares between Uber, Careem, and Ola cabs,utilizing scraping techniques to showcase real-time pricing information. Built on Flutter, it provides users with a convenient way to make informed choices for their rides based on fare comparisons.",
                ),
                _buildJobEntry(
                  title: "EkCabFare",
                  location: "",
                  date: "Full Stack (Frontend+Backend)",
                  description:
                      "This app displays and compares fares between Uber, Careem, and Ola cabs,utilizing scraping techniques to showcase real-time pricing information. Built on Flutter, it provides users with a convenient way to make informed choices for their rides based on fare comparisons.",
                ),
                pw.SizedBox(height: 10),
                pw.Text(
                  "Website + Backend",
                  style: pw.TextStyle(fontSize: 14, color: PdfColors.amber),
                ),
                pw.SizedBox(height: 10),

                _buildJobEntry(
                  title: "Certainli.se",
                  location: "",
                  date: "Deployment",
                  description:
                      "Certainli, born from a deep comprehension of modern challenges in product compliance, is driven by a team with extensive expertise in product development, electronics design, B2B software, and compliance. Co-founded by Hidden Dreams, a Swedish venture builder renowned for innovative software solutions, Certainli is dedicated to simplifying electronic product compliance, with a specific emphasis on supplier documentation. The certain.se portfolio website provides a glimpse into Certainli's commitment to addressing these industry challenges.",
                ),
                _buildJobEntry(
                  title: "Certainli",
                  location: "",
                  date: "Full Stack (Frontend+Backend)",
                  description:
                      "Certainli is a robust platform specializing in scraping electronic components and certificates from diverse sources, presenting the information in an organized manner. Employing MicroServices architecture powered by Docker, Certainli ensures efficient and scalable data handling for a seamless user experience.",
                ),
                _buildJobEntry(
                  title: "FemClinic",
                  location: "",
                  date: "FDeployment +Web Security",
                  description:
                      "Revolutionizing women's health with HarmonyHealth, a modern E-doctor platform seamlessly integrating conventional medicine and alternative healthcare for holistic well-being and hormonal health understanding.",
                ),
                _buildJobEntry(
                  title: "Globe",
                  location: "",
                  date: "Three JS Implementation",
                  description:
                      "A Globe is a unique website where each user interaction results inadot on a Three.js globe, creating a visual representation. As 1 million unique IP users engage, the globe illuminates, symbolizing the collective impact of global interaction.",
                ),
                _buildJobEntry(
                  title: "Globe Deployment",
                  location: "",
                  date: "",
                  description:
                      "A Globe is a unique website where each user interaction results in a dot on a Three.js globe, creating a visual representation. As 1 million unique IP users engage, the globe illuminates, symbolizing the collective impact of giobal interaction.",
                ),
                _buildJobEntry(
                  title: "Hp Appen",
                  location: "",
                  date: "",
                  description:
                      "Hpappen, a Swedish-based MCQ website, is your go-to platform for efficient slaybus preparation, offering a streamlined and comprehensive approach to mastering multiple-choice questions.",
                ),
                _buildJobEntry(
                  title: "Hp Appen Production",
                  location: "",
                  date: "",
                  description:
                      "Hpappen, a Swedish-based MCQ website, is your go-to platform for efficient slaybus preparation, offeringa streamlined and comprehensive approach to mastering multiple-choice questions.",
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
            "ARHAM SARWAR",
            style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          const Text(
            "Senior Flutter Developer (Backend + AI + Deployment)",
            style: TextStyle(fontSize: 12),
          ),
          Text("+92 308 4695012", style: TextStyle(fontSize: 10)),
          Text("arhamsarwar786@gmail.com", style: TextStyle(fontSize: 10)),

          const Text(
            "arhamsarwar786@gmail.com",
            style: TextStyle(fontSize: 12),
          ),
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
            "Senior Flutter Developer with 6+ years of experience in mobile app development, backend integration, and cloud deployment. Skilled in Flutter, Firebase, CI/CD, and DevOps, with expertise in backend systems and Al solutions. Passionate about building scalable, high-quality applications that drive innovation.",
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

          SizedBox(height: 10),
          _buildEduEntryUI(
            school: "Bachelors in Information Technology",
            location: "University of Punjab Lahore",
            date: "2019-2023",
            detail: "Bachelor of Computer Science (BSCS)",
          ),
          _buildEduEntryUI(
            school: "Fs.c Pre-Engineering",
            location: "Islamia College, Lahore",
            date: "2016-2019",
            detail: "Intermediate in Science (ICS)",
          ),
          _buildEduEntryUI(
            school: "Matric",
            location: "Islamia High School, Lahore",
            date: "2014-2016",
            detail:
                "10 GCSEs including Maths (A), Business Studies (B), ICT (C)",
          ),

          const Text(
            "EXPERIENCE",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const Divider(thickness: 2, color: Colors.black),
          _buildJobEntryUI(
            title:
                "Full Stack Developer (Flutter + Backend + Deployments) [Promoted]",
            location: "SecureHops www.securehops.com",
            date: "Sept 2023- Jan 2025",
            description:
                "Developed cross-platform mobile apps using Flutter and Firebase.\nIntegrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.\n. Implemented CI/CD pipelines and cloud deployments (AWS/GCP).\nPromoted for delivering high-quality solutions and mentoring junior developers.",
          ),
          _buildJobEntryUI(
            title: "Team Lead (Flutter + Backend) [Promoted]",
            location: "SecureHops | www.securehops.com",
            date: "Jan 2023 - Jan 2025",
            description:
                "Developed cross-platform mobile apps using Flutter and Firebase.\n Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.\nImplemented CI/CD pipelines and cloud deployments (AWS/GCP).\nPromoted for delivering high-quality solutions and mentoring junior developers.",
          ),
          _buildJobEntryUI(
            title: "Senior Flutter Developer + Backend [Promoted]",
            location: "SecureHops | www.securehops.com",
            date: "July 2022 - Jan 2025",
            description:
                "Developed cross-platform mobile apps using Flutter and Firebase.\nIntegrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.\n Implemented CI/CD pipelines and cloud deployments (AWS/GCP).\nPromoted for delivering high-quality solutions and mentoring junior developers.",
          ),
          _buildJobEntryUI(
            title: "Flutter Developer",
            location: "TYDIUP LIMITED",
            date: "April 2024 - Sept 2025",
            description:
                "Designed and developed a mobile app to connect customers with on-demand cleaning services across the UK.\n Implemented user-friendly booking, scheduling, and service management features.\n Built secure payment and customer profile modules to streamline the service process",
          ),
          _buildJobEntryUI(
            title: "Flutter Developer",
            location: "Salamgram.inc",
            date: "AMar 2019-Jan 2025",
            description:
                "As a Flutter Developer, Contributing to the success of Salamly: Muslim Daily App a comprehensive app for\nMuslimes with 50K + download\nDeveloped features for daily daily prayers, Quran and Islamic tools to enhance user engagement\nPlayed a key role in achieving over 50,000 downloads through optimized performance and user-focused updates",
          ),
          _buildJobEntryUI(
            title: "Flutter Developer",
            location: "Fiverr | Upwork",
            date: "April 2020 - Sept 2022",
            description:
                "Worked as a Freelance Flutter Developer on Fiverr, Upwork delivering high quality flutter and backend solutions.\n.Completed diverse projects with a focus on mobile apps, APIs, and scalable backend systems\n. Maintained a Strong reputation through timely delivery, attention to detail, and excellent client communication\n.Helped clients achieve their goals with tailored, innovative solutions",
          ),
          _buildJobEntryUI(
            title: "Flutter Developer",
            location: "Sendsorta",
            date: "Sept 2024- Dec 2024",
            description:
                "Delivered high-quality solutions with strong technical expertise, ensuring tasks of any size were completed\nefficiently.\nApplied leadership skills to manage projects holistically and drive team success.\nContributed proactively by suggesting innovative ideas beyond assigned tickets.\nRecognized for being a reliable asset to teams and projects in Flutter/FlutterFlow development.",
          ),
          _buildJobEntryUI(
            title: "Flutter Developer",
            location: "WeTeach",
            date: "Dec 2024 - Present",
            description:
                "Developed and launched an app with 5K+ downloads and a 12+ content rating.\n. Built a platform enabling users to sign up and earn by sharing their knowledge and skills.\nIntegrated features for learners to hire experts for quick professional guidance.\nDesigned solutions that help users solve problems efficiently and gain the right direction.",
          ),
          _buildJobEntryUI(
            title: "CTO & Flutter Developer",
            location: "Harry Clark",
            date: "",
            description:
                "Currently working as a CTO & Senior Flutter Developer for an Islamic App, Wirdbook, with over 10,000 downloads\n. Built and maintained core features using Flutter and APIs, improving load times 70% and boosting user retension\n.Fouced on delivering a spiritually enriching experience with design and innovative features\n.Achieved 10K+ downloads through robust performance, user engagement and continuous updates",
          ),
          _buildJobEntryUI(
            title: "CTO & Flutter Developer",
            location: "Griot Connects",
            date: "",
            description:
                "Developed a mobile app for users to buy and sell eBooks online.\nImplemented secure authentication, payment integration, and digital library management.\nEnabled easy upload, search, and purchase of eBooks with a smooth user experience.\nBuilt a scalable FlutterFlow-based solution to support growing user and content needs.",
          ),
          _buildJobEntryUI(
            title: "CTO & Flutter Developer",
            location: "IQRA QURAN APP",
            date: "",
            description:
                "Led the development of the IQRA Quran App, providing offline access to the Holy Quran.\nDirected the technical strategy and architecture to ensure scalability, security, and smooth user experience.\nFocused on ease of use, designing an intuitive interface for seamless navigation of Surahs and Juz.\nOversaw end-to-end development, ensuring the app met high performance and accessibility standards.",
          ),
          _buildJobEntryUI(
            title: "CTO & Flutter Developer",
            location: "JoinCircleUp",
            date: "",
            description:
                " Developed a Flutter mobile app for students to find jobs.\nBuilt Flutter web panels for employers to post jobs and admins to manage features.\n Managed the end-to-end development and deployment of the platform",
          ),
          _buildJobEntryUI(
            title: "Senior Flutter & Backend Developer",
            location: "OnPlo",
            date: "",
            description:
                "Built a secure all-in-one platform with chat, storage, jobs, accounts, and payments.\nDeveloped the Flutter mobile app and NestJS backend for scalability and security.\nDelivered a unified digital solution under one roof",
          ),
          _buildJobEntryUI(
            title: "Senior Developer",
            location: "OnPlo",
            date: "",
            description:
                "Developed the Umazing eCommerce app with seamless product browsing and purchasing features.\nBuilt a scalable Flutter solution ensuring smooth UI/UXand secure transactions.\nContributed to the end-to-end development and deployment of the app.",
          ),
          _buildJobEntryUI(
            title: "Senior Developer",
            location: "NubesSIM",
            date: "",
            description:
                "Developed the Nubes app for online eSIM purchase and global usage.\nImplemented secure transactions, account management, and eSIM activation ",
          ),

          const Text(
            "CORE SKILLS",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const Divider(thickness: 2, color: Colors.black),
          _buildEduEntryUI(
            school: "Flutter & Dart ",
            location: "",
            date: "",
            detail: "- Cross-Platform Development, iOS & Android",
          ),
          _buildEduEntryUI(
            school: "Firebase Suite ",
            location: "",
            date: "",
            detail: "- Auth, Firestore, Storage, Cloud Functions, Messaging",
          ),
          _buildEduEntryUI(
            school: "Backend Development  ",
            location: "",
            date: "",
            detail: "- Node.js, Laravel, REST, GraphQL, Express.js",
          ),
          _buildEduEntryUI(
            school: "State Management  ",
            location: "",
            date: "",
            detail: "- Provider, Riverpod, BLoC, GetX, Cubit",
          ),
          _buildEduEntryUI(
            school: "DevOps & Deployment   ",
            location: "",
            date: "",
            detail:
                "-  CI/CD, Docker, Kubernetes, GitHub Actions, Bitbucket Pipelines, App Store / Play Store Deployment",
          ),
          _buildEduEntryUI(
            school: "Al & ML Integration",
            location: "",
            date: "",
            detail: "- TensorFlow Lite, Firebase ML Kit, OpenAI APIs",
          ),
          _buildEduEntryUI(
            school: "Databases ",
            location: "",
            date: "",
            detail: "- MySQL, PostgreSQL, MongoDB, SQLite",
          ),
          _buildEduEntryUI(
            school: "Version Control  ",
            location: "",
            date: "",
            detail: "- Git, GitHub, GitLab, Bitbucket",
          ),
          _buildEduEntryUI(
            school: "Project Tools ",
            location: "",
            date: "",
            detail: "- Jira, Trello, ClickUp, Agile/Scrum",
          ),
          const Text(
            "SKILLS",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const Divider(thickness: 2, color: Colors.black),
          _buildJobEntryUI(
            title: "FPush Notifications (FCM, APNs)",
            location: "",
            date: "",
            description: "",
          ),
          _buildJobEntryUI(
            title: "Firebase Suite ",
            location: "",
            date: "",
            description:
                " Auth, Firestore, Storage, Cloud Functions, Messaging",
          ),
          _buildJobEntryUI(
            title: "Backend Development  ",
            location: "",
            date: "",
            description: "- Node.js, Laravel, REST, GraphQL, Express.js",
          ),
          _buildJobEntryUI(
            title: "State Management",
            location: "",
            date: "",
            description: "- Provider, Riverpod, BLoC, GetX, Cubit",
          ),
          _buildJobEntryUI(
            title: "DevOps & Deployment",
            location: "",
            date: "",
            description:
                "- CI/CD, Docker, Kubernetes, GitHub Actions, Bitbucket Pipelines",
          ),
          _buildJobEntryUI(
            title: "Al & ML Integration ",
            location: "",
            date: "",
            description: "-TensorFlow Lite, Firebase ML Kit, OpenAl APIs",
          ),
          _buildJobEntryUI(
            title: "Databases",
            location: "",
            date: "",
            description: "-MySQL, PostgreSQL, MongoDB, SQLite",
          ),
          _buildJobEntryUI(
            title: "Version Control ",
            location: "",
            date: "",
            description: "-Git, GitHub, GitLab, Bitbucket",
          ),
          _buildJobEntryUI(
            title: "Project Tools ",
            location: "",
            date: "",
            description: "-Jira, Trello, ClickUp, Agile/Scrum",
          ),
          const Text(
            "Projects",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const Divider(thickness: 2, color: Colors.black),
          Text(
            "Mobile Applications",
            style: TextStyle(fontSize: 14, color: Colors.amber),
          ),
          SizedBox(height: 10),

          _buildJobEntryUI(
            title: "Sendsorta",
            location: "",
            date: "Complete Functional App",
            description:
                "SENDSORTA is a dedicated parent-carer app that providespersonalized guidance, 24/7 support, and expert-ledresources for raising children with special needs.It empowers families with tools to manage education, care,and development in an accessible and holistic way.",
          ),
          _buildJobEntryUI(
            title: "Griot Connects",
            location: "",
            date: "Complete Functional App",
            description:
                "Griot Connects is an online platform to sell and purchase eBooks with ease, bringing authors and readers together in one place. It empowers storytellers to share their works globally while while giving readers instant access to meaningful digital content.",
          ),
          _buildJobEntryUI(
            title: "CircleUp",
            location: "",
            date: "Complete Functional App",
            description:
                "The JOBs platform connects students with employment opportunities while enabling employers to post jobs easily. Built with Flutter, it features a mobile app for students and a web-based panel for employees and admins with full control and management.",
          ),
          _buildJobEntryUI(
            title: "OnFekwa",
            location: "",
            date: "Complete Functional App",
            description:
                "OnFekwa is a French mobile app designed to help users discover the best nearby places based on their current location. I contributed as a Senior FlutterFlow Developer, focusing on building smooth and intuitive user experiences. The app is set to launch soon, bringing local discovery to users in France.",
          ),
          _buildJobEntryUI(
            title: "Hikary",
            location: "",
            date: "Complete Functional App",
            description:
                "Hikary isa smart vehicle management app that helps users track current, past, and future maintenance schedules. It allows monitoring of vehicle condition, mileage, and overall performance from a single platform. I worked as a Senior Flutter Developer, ensuring smooth functionality and a userfriendly experience.",
          ),
          _buildJobEntryUI(
            title: "Yobbalema",
            location: "",
            date: "Complete Functional App",
            description:
                "Yobbalema is an online driving app that connects customers with drivers for convenient rides. I worked as an lonic Developer (Capacitor), focusing on fixing critical issues and ensuring smooth functionality. The app is available on both Android and iOS platforms.",
          ),
          _buildJobEntryUI(
            title: "Mutaqi Quran App",
            location: "",
            date: "Complete Functional App",
            description:
                "Mutaqi Quran App is a digital Quran application serving a large and growingccommunity of users. It provides easy access to the Holy Quran with featurescthat enhance the reading and learning experience. I worked in React Nativecto manage and handle the core business logic of the mobile app.",
          ),
          _buildJobEntryUI(
            title: "Bissi Player",
            location: "",
            date: "Complete Functional App",
            description:
                "Bissi Player is an Africa-based streaming app that allows users to watch movies and news online using IPTV APIs. The app was built with both Pro and Lite versions to cater to different user needs. I worked as ",
          ),
          _buildJobEntryUI(
            title: "Kamaee",
            location: "",
            date: "Complete Functional App",
            description:
                "Kamaee is a local Pakistani online marketplace app, inspired by platforms like Fiverr, where users can offer and hire services. It enables freelancers and clients to connect easily within the local ecosystem. I worked in React Native to manage and implement the business logic of the application. ",
          ),
          _buildJobEntryUI(
            title: "WirdBook",
            location: "",
            date: "Complete Functional App",
            description:
                "The Wird Book is a spiritual guide of daily litanies rooted in Prophetic traditions, compiled by Shaykh Hazem Abughazaleh. It serves as an accessible path for seekers of God, inspired by the teachings of Imam Abulhasan Al-Shadhili. ",
          ),
          _buildJobEntryUI(
            title: "WeTeachs",
            location: "",
            date: "Complete Functional App",
            description:
                "Sign up and earn by sharing your knowledge-any skill you've learned could help someone in need. If you're stuck and can't solve a problem, hire an expert for quick, professional guidance to get you on the right path.",
          ),
          _buildJobEntryUI(
            title: "Nubes App",
            location: "",
            date: "Complete Functional App",
            description:
                "A seamless platform to purchase eSIMs online and use them worldwide without the hassle of physical SIM cards. It offers instant connectivity, global coverage, and easy activation for travelers and professionals.",
          ),
          _buildJobEntryUI(
            title: "OnPlo",
            location: "",
            date: "Complete Functional App",
            description:
                "OnPlo is a digital ecosystem designed to keep user data and activities secure under one platform. It brings together chat, storage, jobs, accounts, and payments all in one roof. I am working as a Senior Flutter Developer and Backend NestjS Developer, building a seamless and secure experience.",
          ),
          _buildJobEntryUI(
            title: "Umazing",
            location: "",
            date: "Complete Functional App",
            description:
                "Umazing is a feature-rich eCommerce app built to provide users with a seamless online shopping experience. It offers product browsing, secure payments, and smooth order management within one platform. I worked as a Senior Flutter Developer at Umazing, focusing on building a highperforming and user-friendly app.",
          ),
          _buildJobEntryUI(
            title: "Visual Fraction Calculator",
            location: "",
            date: "Complete Functional App",
            description:
                "Visual Fraction Calculator is a mobile app designed to make fraction calculations easy and accessible on the go. It was developed for both Android and iOS platforms, providing a simple yet powerful tool for students and professionals. I contributed to building and refining the app to deliver accurate and user-friendly functionality.",
          ),
          _buildJobEntryUI(
            title: "Rafeal",
            location: "",
            date: "Complete Functional App",
            description:
                "Rafeal is a mobile app developed for small organizations to streamline business formula calculations. It helps users analyze data and predict potential correlations for smarter decision-making. The app is designed to be efficient, accurate, and user-friendly for professional use.",
          ),
          _buildJobEntryUI(
            title: "PizzaPlay",
            location: "",
            date: "Complete Functional App",
            description:
                "PizzaPlay is an Italian app that merges pizza delivery with fun in-app games for customers. I worked as a Flutter and FlutterFlow Developer, integrating dynamic games and improving delivery management.",
          ),
          _buildJobEntryUI(
            title: "FAMS",
            location: "",
            date: "Complete Functional App",
            description:
                "FAMS is a live tracking app built for drivers to monitor routes and performance. I worked as a Flutter Developer, fixing major bugs and improving the real-time tracking features.",
          ),
          _buildJobEntryUI(
            title: "BargainEx",
            location: "",
            date: "Complete Functional App",
            description:
                "Bargain Exchange is your ultimate platform for buying and selling, offering a diverse range of categories from electronics to fashion and collectibles",
          ),
          _buildJobEntryUI(
            title: "Salamy",
            location: "",
            date: "Specific Sections",
            description:
                "Discover the ultimate Islamic app for Quran reading, Islamic quotes, and social networking.",
          ),
          _buildJobEntryUI(
            title: "ohReady",
            location: "",
            date: "Complete Functional App",
            description:
                "With Oh Ready you can order food from your mobile phone in your town. OhReady will delivery your food at your door step",
          ),

          _buildJobEntryUI(
            title: "InstaCalm Anxiety",
            location: "",
            date: "Flow Setup + Payments",
            description:
                "InstaCalm Anxiety Treatment app, developed by a top U.S. anxiety therapist, employs 30+ Cognitive Behavioural Hypnotherapy Sessions for instant anxiety relief.",
          ),
          _buildJobEntryUI(
            title: "Funky",
            location: "",
            date: "Full Stack (Frontend+Backend)",
            description:
                "Funky is a multifaceted social media application offering modes for creators,kids, and advertisers to engage and earn",
          ),
          _buildJobEntryUI(
            title: "Roshi Career",
            location: "",
            date: "Complete Functional App",
            description:
                "Roshi is a specialized career app akin to Linkedin, tailored for recruiters and job seekers, featuring a built-in CV generator for streamlined professional profile creation.",
          ),
          _buildJobEntryUI(
            title: "ohReady Admin",
            location: "",
            date: "Complete Functional App",
            description:
                "With Oh Ready you can order food from your mobile phone in your town. Oh Ready will delivery your food at your door step",
          ),
          _buildJobEntryUI(
            title: "Fittech",
            location: "",
            date: "Complete Functional App",
            description:
                "Fittech App, designed for gyms and Spanish speakers, is a fitness-oriented application facilitating daily fitness tracking. Tailored to enhance the workout experience, it integrates seamlessly with a focus on Spanish-language users.",
          ),
          _buildJobEntryUI(
            title: "Ping",
            location: "",
            date: "Complete Functional App",
            description:
                "Ping, a dynamic social media app, facilitates local connections with features like nearby contacts, friend connections, news feeds, and posts.",
          ),
          _buildJobEntryUI(
            title: "AirHomeRestaurant",
            location: "",
            date: "Complete Functional App",
            description:
                "AirHomeRestaurant is a specialized application catering to a specific restaurant, featuring a dual interface for sellers and buyers, akin to platforms like FoodPanda. It streamlines the process, showcasing a comprehensive list of food items for a seamless dining experience.",
          ),
          _buildJobEntryUI(
            title: "IQRA Quran App",
            location: "",
            date: "Complete Functional App",
            description:
                "IQRA is a Quran app offering features like Quranic content, prayer times tasbeeh, and information on names of Allah and Prophet Muhammad. Designed for offline use, it provides a comprehensive resource for users seeking Quranic guidance and Islamic practices.",
          ),
          _buildJobEntryUI(
            title: "Reverse Disease",
            location: "",
            date: "Full Stack (Frontend+Backend)",
            description:
                "Reverse Disease is a health tracking app that monitors fasting, steps, weight, and more, providing a comprehensive tool for users aiming to improve their overall well-being.",
          ),
          _buildJobEntryUI(
            title: "Amici",
            location: "",
            date: "Specific Sections",
            description:
                "Amici App is designed to streamline the process of booking a chef for entire days to cater to your culinary needs at home.",
          ),
          _buildJobEntryUI(
            title: "United Proposal",
            location: "",
            date: "Full Stack (Frontend+Backend)",
            description:
                "United Proposal is an online matchmaking platform facilitating the search for ideal life partners while also offering features like discovering wedding venues and related services. The comprehensive app includes an admin panel developed in Flutter web for efficient management and control.",
          ),
          _buildJobEntryUI(
            title: "PricePro",
            location: "",
            date: "Specific Sections",
            description:
                "Application to manage menus of different branches of restaurant. Copy/ Move items across branches and set different rates.",
          ),
          _buildJobEntryUI(
            title: "MyCash",
            location: "",
            date: "Complete Functional App",
            description:
                "MyCash is a no-interest loan application designed to provide easy and compassionate financial assistance to users in need, offering a user-friendly",
          ),
          _buildJobEntryUI(
            title: "Flavourz Restaurant",
            location: "",
            date: "Complete Functional App",
            description:
                "Flavourz is a dedicated food application tailored for a specific restaurant, offering a seamless and specialized platform for customers to explore",
          ),
          _buildJobEntryUI(
            title: "Tritt",
            location: "",
            date: "Complete Functional App",
            description:
                "Tritt is a FlutterFlow app resembling TrueCaller, with features such as SMSfetching and storage to Firestore, as well as Agora chat and call functionalities",
          ),
          _buildJobEntryUI(
            title: "LockSmith Guru",
            location: "",
            date: "Complete Functional App",
            description:
                "Locksmith Guru is a specialized app designed for resolving various types of locks in Dubai, including those on cars, doors, and more",
          ),
          _buildJobEntryUI(
            title: "EkCabFare",
            location: "",
            date: "Full Stack (Frontend+Backend)",
            description:
                "This app displays and compares fares between Uber, Careem, and Ola cabs,utilizing scraping techniques to showcase real-time pricing information. Built on Flutter, it provides users with a convenient way to make informed choices for their rides based on fare comparisons.",
          ),
          _buildJobEntryUI(
            title: "EkCabFare",
            location: "",
            date: "Full Stack (Frontend+Backend)",
            description:
                "This app displays and compares fares between Uber, Careem, and Ola cabs,utilizing scraping techniques to showcase real-time pricing information. Built on Flutter, it provides users with a convenient way to make informed choices for their rides based on fare comparisons.",
          ),
          SizedBox(height: 10),
          Text(
            "Website + Backend",
            style: TextStyle(fontSize: 14, color: Colors.amber),
          ),
          SizedBox(height: 10),

          _buildJobEntryUI(
            title: "Certainli.se",
            location: "",
            date: "Deployment",
            description:
                "Certainli, born from a deep comprehension of modern challenges in product compliance, is driven by a team with extensive expertise in product development, electronics design, B2B software, and compliance. Co-founded by Hidden Dreams, a Swedish venture builder renowned for innovative software solutions, Certainli is dedicated to simplifying electronic product compliance, with a specific emphasis on supplier documentation. The certain.se portfolio website provides a glimpse into Certainli's commitment to addressing these industry challenges.",
          ),
          _buildJobEntryUI(
            title: "Certainli",
            location: "",
            date: "Full Stack (Frontend+Backend)",
            description:
                "Certainli is a robust platform specializing in scraping electronic components and certificates from diverse sources, presenting the information in an organized manner. Employing MicroServices architecture powered by Docker, Certainli ensures efficient and scalable data handling for a seamless user experience.",
          ),
          _buildJobEntryUI(
            title: "FemClinic",
            location: "",
            date: "FDeployment +Web Security",
            description:
                "Revolutionizing women's health with HarmonyHealth, a modern E-doctor platform seamlessly integrating conventional medicine and alternative healthcare for holistic well-being and hormonal health understanding.",
          ),
          _buildJobEntryUI(
            title: "Globe",
            location: "",
            date: "Three JS Implementation",
            description:
                "A Globe is a unique website where each user interaction results inadot on a Three.js globe, creating a visual representation. As 1 million unique IP users engage, the globe illuminates, symbolizing the collective impact of global interaction.",
          ),
          _buildJobEntryUI(
            title: "Globe Deployment",
            location: "",
            date: "",
            description:
                "A Globe is a unique website where each user interaction results in a dot on a Three.js globe, creating a visual representation. As 1 million unique IP users engage, the globe illuminates, symbolizing the collective impact of giobal interaction.",
          ),
          _buildJobEntryUI(
            title: "Hp Appen",
            location: "",
            date: "",
            description:
                "Hpappen, a Swedish-based MCQ website, is your go-to platform for efficient slaybus preparation, offering a streamlined and comprehensive approach to mastering multiple-choice questions.",
          ),
          _buildJobEntryUI(
            title: "Hp Appen Production",
            location: "",
            date: "",
            description:
                "Hpappen, a Swedish-based MCQ website, is your go-to platform for efficient slaybus preparation, offeringa streamlined and comprehensive approach to mastering multiple-choice questions.",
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
