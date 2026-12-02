import '../../models/experience_model.dart';
import '../../models/project_model.dart';
import '../../models/skill_group_model.dart';
import 'portfolio_projects_data.dart';

/// Single source of truth for Pradeep Trivedi's portfolio data,
/// derived directly from Pradeep_Trivedi_Senior_Flutter_Developer_Resume.docx.
abstract final class PortfolioData {
  // Profile
  static const String name = 'Pradeep Trivedi';
  static const String monogram = 'PT';
  static const String heroGreeting = 'Hi there!';
  static const List<String> heroRoles = [
    'Senior Flutter Developer',
    'Android & iOS',
    'Flutter Web',
  ];
  static const String title = 'Senior Flutter Developer';
  static const String subtitle = 'Android, iOS & Web Applications';
  static const String location = 'Ahmedabad, Gujarat, India';
  static const String phone = '+91 9079009833';
  static const String email = 'pradeep.itg21@gmail.com';
  static const String linkedInUrl =
      'https://www.linkedin.com/in/pradeep-trivedi-b82833129/';
  static const String copyrightText =
      '© 2026 Pradeep Trivedi. Built with Flutter Web.';

  static const String summary =
      'Senior Flutter Developer with 8+ years of overall mobile and cross-platform '
      'engineering experience (including 6+ years in Flutter/Dart) building '
      'production-grade Android, iOS, and Web applications. Proven track record of '
      'architecting and delivering 12+ live applications across multi-role ecosystems '
      '(Customer, Partner/Vendor, Driver), FinTech/Payments, E-Commerce, Enterprise ERP, '
      'and EdTech. Deep expertise in Clean Architecture, MVVM, Riverpod, Provider, '
      'REST APIs, Firebase, payment gateway integrations, and end-to-end Google Play Store, '
      'Apple App Store, and Web deployments.';

  // Hero highlights
  static const List<({String value, String label})> heroMetrics = [
    (value: '8+', label: 'Years Overall Development Experience'),
    (value: '6+', label: 'Years Flutter Experience'),
    (value: '12+', label: 'Live Applications'),
  ];

  // Navigation items
  static const List<String> navSections = [
    'Home',
    'About',
    'Skills',
    'Experience',
    'Projects',
    'Education',
    'Contact',
  ];

  // Project categories (All Projects + 5 domain categories)
  static const List<String> projectCategories = [
    'All Projects',
    'Mobile Applications',
    'FinTech',
    'E-Commerce',
    'Enterprise',
    'Web Applications',
  ];

  // 8 Technical Skill Groups
  static const List<SkillGroupModel> skillGroups = [
    SkillGroupModel(
      title: 'Cross-Platform & Mobile',
      skills: [
        'Flutter',
        'Dart',
        'Flutter Web (Responsive & Adaptive UI)',
        'Android (Kotlin, Java)',
        'iOS (Xcode, TestFlight)',
      ],
    ),
    SkillGroupModel(
      title: 'Architecture & State Management',
      skills: [
        'Clean Architecture',
        'MVVM',
        'Riverpod',
        'Provider',
        'Repository Pattern',
        'Modular Feature Architecture',
      ],
    ),
    SkillGroupModel(
      title: 'Networking & Local Storage',
      skills: [
        'REST APIs',
        'Dio',
        'HTTP',
        'Retrofit',
        'JSON Serialization',
        'SQLite',
        'Room',
        'Secure Local Storage',
      ],
    ),
    SkillGroupModel(
      title: 'Firebase & Cloud Services',
      skills: [
        'Firebase Auth',
        'Cloud Messaging (FCM)',
        'Firestore',
        'Realtime Database',
        'Cloud Functions',
        'Storage',
        'Crashlytics',
        'ML Kit',
      ],
    ),
    SkillGroupModel(
      title: 'Payments, Auth & SDKs',
      skills: [
        'Stripe',
        'PayPal',
        'Razorpay',
        'AgreePay',
        'Google Sign-In',
        'Apple Sign-In',
        'OAuth 2.0',
        'RBAC',
        'Agora SDK',
        'Vimeo SDK',
        'SAP APIs',
      ],
    ),
    SkillGroupModel(
      title: 'Deep Linking & Platform Integration',
      skills: [
        'App Links (Android)',
        'Universal Links (iOS)',
        'MethodChannels / Native Platform Integration',
      ],
    ),
    SkillGroupModel(
      title: 'AI / ML & Media',
      skills: [
        'Face Recognition',
        'Text Recognition (Firebase ML Kit)',
        'Real-time Video Streaming',
      ],
    ),
    SkillGroupModel(
      title: 'Deployment, CI/CD & Tools',
      skills: [
        'Google Play Console',
        'Apple App Store Connect',
        'TestFlight',
        'CI/CD Pipelines',
        'Git',
        'GitHub',
        'Jira (Agile/Scrum)',
        'Android Studio',
        'VS Code',
        'Xcode',
      ],
    ),
  ];

  // 3 Professional Experiences
  static const List<ExperienceModel> experiences = [
    ExperienceModel(
      role: 'Senior Flutter & Android Developer',
      company: 'Sinon Tech Pvt. Ltd.',
      location: 'Ahmedabad, India',
      period: 'October 2023 – Present',
      isCurrent: true,
      highlights: [
        'Lead end-to-end architecture and delivery of scalable Flutter applications across Android, iOS, and Web for domestic and international clients.',
        'Spearheaded development of multi-app ecosystems (Customer, Partner/Vendor, and Driver apps) and FinTech/Enterprise platforms including Valezo Suite, ZibaaPay, Souqkit, Wonderful Group, and Unipharma.',
        'Enforce Clean Architecture and MVVM patterns with Riverpod/Provider, improving code maintainability, testability, and feature delivery speed.',
        'Manage complete release lifecycles across Google Play Console, Apple App Store Connect (Xcode, TestFlight, provisioning/signing), and Flutter Web deployments.',
        'Implement secure authentication (Google Sign-In, Apple Sign-In, OAuth, Role-Based Access Control), FCM push notifications, and deep linking.',
        'Collaborate directly with international clients on technical requirements, Agile sprint planning (Jira), API contract design, and code reviews.',
      ],
    ),
    ExperienceModel(
      role: 'Senior Android & Flutter Developer',
      company: 'Horizon Infotech Pvt. Ltd.',
      location: 'Ahmedabad, India',
      period: 'January 2020 – September 2023',
      highlights: [
        'Architected and delivered 8+ production mobile and cross-platform applications across Android, iOS, and Web.',
        'Built and scaled Flutter applications alongside native Kotlin/Java Android apps using MVVM, Room, Retrofit, and Dio.',
        'Implemented Firebase Cloud Functions, ML Kit (face recognition and text recognition), referral workflows, and real-time notifications.',
        'Integrated multiple payment gateways including Stripe, PayPal, Razorpay, and AgreePay with secure checkout and transaction handling.',
        'Managed Google Play Store beta testing tracks, staged rollouts, and production releases while mentoring junior developers and coordinating with QA.',
      ],
    ),
    ExperienceModel(
      role: 'Junior Android Developer',
      company: 'Orange Techsol Pvt. Ltd.',
      location: 'Ahmedabad, India',
      period: 'May 2018 – January 2020',
      highlights: [
        'Developed native Android applications using Java and Kotlin with RESTful API integration and JSON parsing.',
        'Implemented offline data persistence using SQLite and applied OOP and clean coding fundamentals.',
        'Contributed to production bug fixing, UI implementation, and initial Play Store app releases.',
      ],
    ),
  ];

  // Education
  static const EducationModel education = EducationModel(
    degree: 'Master of Computer Applications (MCA)',
    institution: 'Govt. Engineering College, Bikaner',
    location: 'Rajasthan, India',
    period: '2014 – 2017',
  );

  // Published Applications
  static const List<String> googlePlayApps = [
    'Big Success (com.horizzon.bigsuccess)',
    'Distance Calculator (com.horizzon.distancecalculator)',
    'Digital Class',
    'Khatu Repair (Customer & Vendor)',
    'Decent Marketing Management',
    'Health 24*7',
    'Mechcard (FinERP)',
  ];

  static const List<String> additionalProductionReleases = [
    'Valezo',
    'Valezo Partner',
    'Valezo Driver',
    'ZibaaPay',
    'Souqkit',
    'Wonderful Group',
    'Unipharma',
    'TutorTod',
    'Inching Toward Success',
  ];

  // 9 Key Projects
  static const List<ProjectModel> projects = PortfolioProjectsData.projects;
}
