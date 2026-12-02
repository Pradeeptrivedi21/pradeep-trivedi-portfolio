import '../../models/project_model.dart';

/// The 9 key projects from Pradeep_Trivedi_Senior_Flutter_Developer_Resume.docx.
abstract final class PortfolioProjectsData {
  static const List<ProjectModel> projects = [
    ProjectModel(
      id: 'valezo-ecosystem',
      title: 'Valezo Ecosystem',
      subtitle: 'Valezo, Valezo Partner & Valezo Driver',
      description:
          'A 3-app service and commerce ecosystem covering Customer, Merchant/Vendor, and Delivery/Logistics workflows with real-time order lifecycle management and FCM push notifications.',
      categories: ['Mobile Applications', 'E-Commerce'],
      techStack: ['Flutter', 'Dart', 'REST APIs', 'Firebase (FCM, Auth)', 'State Management'],
      platforms: ['Android', 'iOS'],
      role: 'Lead Architecture & Cross-Platform Development',
      highlights: [
        'Architected and developed a 3-app service/commerce ecosystem covering Customer (Valezo), Merchant/Vendor (Valezo Partner), and Delivery/Logistics (Valezo Driver) workflows.',
        'Built real-time order lifecycle management, partner inventory/order acceptance, and driver trip/status updates with push notifications (FCM).',
        'Delivered consistent, responsive cross-platform UI/UX across Android and iOS with role-based workflows and shared architectural modules.',
      ],
    ),
    ProjectModel(
      id: 'zibaapay',
      title: 'ZibaaPay',
      subtitle: 'FinTech & Digital Payment Application',
      description:
          'A secure FinTech mobile application enabling seamless digital payments, transaction tracking, and user account management with robust validation and secure session handling.',
      categories: ['Mobile Applications', 'FinTech'],
      techStack: ['Flutter', 'Dart', 'REST APIs', 'Secure Storage', 'Firebase'],
      platforms: ['Android', 'iOS'],
      role: 'Senior Flutter Developer',
      highlights: [
        'Developed a secure FinTech mobile application enabling seamless digital payments, transaction tracking, and user account management.',
        'Implemented robust API integration, input validation, secure token/session handling, and responsive financial UI workflows.',
        'Optimized app performance and error handling to ensure reliable payment and transaction experiences across Android and iOS.',
      ],
    ),
    ProjectModel(
      id: 'souqkit',
      title: 'Souqkit',
      subtitle: 'E-Commerce Marketplace (Mobile & Web)',
      description:
          'Cross-platform e-commerce marketplace supporting product discovery, cart/checkout, vendor management, and order processing across Android, iOS, and Web.',
      categories: ['Mobile Applications', 'E-Commerce', 'Web Applications'],
      techStack: ['Flutter', 'Dart', 'Provider', 'Dio'],
      platforms: ['Android', 'iOS', 'Web'],
      role: 'Senior Flutter Developer',
      highlights: [
        'Built a cross-platform e-commerce marketplace supporting product discovery, cart/checkout, vendor management, and order processing.',
        'Developed reusable, responsive UI components and optimized API pagination, caching, and rendering performance.',
      ],
    ),
    ProjectModel(
      id: 'wonderful-group',
      title: 'Wonderful Group',
      subtitle: 'Enterprise / Multi-Module Application',
      description:
          'Scalable cross-platform enterprise application supporting multi-role business workflows across mobile and web with clean modular architecture.',
      categories: ['Enterprise', 'Mobile Applications', 'Web Applications'],
      techStack: ['Flutter', 'Dart', 'REST APIs', 'Role-Based Access'],
      platforms: ['Android', 'iOS', 'Web'],
      role: 'Senior Flutter Developer',
      highlights: [
        'Developed a scalable cross-platform application for Wonderful Group supporting multi-role business workflows across mobile and web.',
        'Implemented clean modular architecture, API integrations, and responsive layouts tailored for enterprise usability.',
      ],
    ),
    ProjectModel(
      id: 'unipharma',
      title: 'Unipharma',
      subtitle: 'Enterprise Pharmaceutical Management System',
      description:
          'Enterprise-grade cross-platform application for pharmaceutical vendor and order management integrated with SAP APIs and role-based access control (RBAC).',
      categories: ['Enterprise', 'Mobile Applications'],
      techStack: ['Flutter', 'Provider', 'Dio', 'SAP APIs', 'RBAC'],
      platforms: ['Android', 'iOS'],
      role: 'Senior Flutter Developer',
      highlights: [
        'Built an enterprise-grade cross-platform application for pharmaceutical vendor and order management integrated with SAP APIs.',
        'Implemented role-based access control (RBAC) and optimized data-heavy screens for smooth performance.',
      ],
    ),
    ProjectModel(
      id: 'tutortod',
      title: 'TutorTod',
      subtitle: 'Online Tutoring Platform',
      description:
          'Real-time online tutoring platform featuring live video calling via Agora SDK, dual payment gateways (Stripe & PayPal), and offline caching with Room.',
      categories: ['Mobile Applications'],
      techStack: ['Android (Kotlin)', 'MVVM', 'Room', 'Retrofit', 'Agora SDK', 'Stripe', 'PayPal'],
      platforms: ['Android'],
      role: 'Senior Android Developer',
      highlights: [
        'Developed a real-time online tutoring platform featuring live video calling via Agora SDK and dual payment gateways (Stripe & PayPal).',
        'Implemented offline caching with Room and managed production Play Store deployment.',
      ],
    ),
    ProjectModel(
      id: 'inching-toward-success',
      title: 'Inching Toward Success',
      subtitle: 'Offline-First Goal & Milestone Tracking App',
      description:
          'Offline-first goal and milestone tracking application built with Flutter, Provider, and SQLite with seamless REST API synchronization.',
      categories: ['Mobile Applications'],
      techStack: ['Flutter', 'Provider', 'SQLite', 'REST APIs'],
      platforms: ['Android', 'iOS'],
      role: 'Flutter Developer',
      highlights: [
        'Built an offline-first goal and milestone tracking app using Flutter, Provider, and SQLite.',
        'Implemented reliable REST API sync for seamless multi-session progress persistence.',
      ],
    ),
    ProjectModel(
      id: 'digital-class-big-success',
      title: 'Digital Class / Big Success',
      subtitle: 'EdTech Video Learning & Course Platforms',
      description:
          'Production EdTech platforms on Google Play supporting paid/combo courses, Vimeo SDK video streaming, PDFs, and secure payment flows.',
      categories: ['Mobile Applications', 'E-Commerce'],
      techStack: ['Android', 'Firebase', 'Vimeo SDK', 'SQLite'],
      platforms: ['Android'],
      role: 'Senior Android Developer',
      highlights: [
        'Built EdTech platforms supporting paid and combo courses, video streaming via Vimeo SDK, PDF study materials, and secure payments.',
        'Published Big Success (com.horizzon.bigsuccess) and Digital Class on Google Play Store.',
      ],
    ),
    ProjectModel(
      id: 'khatu-repair',
      title: 'Khatu Repair',
      subtitle: 'Customer & Vendor Vehicle Repair Platform',
      description:
          'Two-sided vehicle repair booking and mechanic order-management platform published on Google Play Store for both customers and vendors.',
      categories: ['Mobile Applications', 'E-Commerce'],
      techStack: ['Kotlin', 'MVVM', 'Android', 'REST APIs'],
      platforms: ['Android'],
      role: 'Senior Android Developer',
      highlights: [
        'Built a two-sided vehicle repair booking and mechanic order-management platform (Customer & Vendor apps).',
        'Architected with Kotlin and MVVM and published both Customer and Vendor apps to Google Play Store.',
      ],
    ),
  ];
}
