import '../../models/project_model.dart';

/// The 9 key projects from Pradeep_Trivedi_Senior_Flutter_Developer_Resume.docx.
abstract final class PortfolioProjectsData {
  static const List<ProjectModel> projects = [
    ProjectModel(
      id: 'valezo-ecosystem',
      title: 'Valezo Ecosystem',
      subtitle: 'Valezo, Valezo Partner & Valezo Driver',
      description:
          'A 3-app smart valet parking ecosystem covering Customer (Valezo), Merchant/Partner (Valezo Partner), and Driver (Valezo Driver) workflows with real-time tracking, driver management, and FCM push notifications.',
      categories: ['Mobile Applications', 'E-Commerce'],
      techStack: ['Flutter', 'Dart', 'REST APIs', 'Firebase (FCM, Auth)', 'State Management'],
      platforms: ['Android', 'iOS'],
      role: 'Lead Architecture & Cross-Platform Development',
      previewImages: [
        'assets/images/projects/valezo_home.jpg',
        'assets/images/projects/valezo_partner_portal.jpg',
        'assets/images/projects/valezo_driver_home.png',
        'assets/images/projects/valezo_parking_details.jpg',
        'assets/images/projects/valezo_partner_home.jpg',
        'assets/images/projects/valezo_driver_location.jpg',
      ],
      subApps: [
        ProjectSubApp(
          name: 'Valezo',
          subtitle: 'Customer App — Valet, Made Smarter',
          appStoreUrl: 'https://apps.apple.com/in/app/valezo/id6803908530',
          playStoreUrl:
              'https://play.google.com/store/apps/details?id=com.sinon.valezo&hl=en_IN',
          screenshots: [
            'assets/images/projects/valezo_home.jpg',
            'assets/images/projects/valezo_parking_details.jpg',
            'assets/images/projects/valezo_onboarding_track.jpg',
            'assets/images/projects/valezo_onboarding_parking.jpg',
            'assets/images/projects/valezo_login.jpg',
            'assets/images/projects/valezo_profile.png',
            'assets/images/projects/valezo_review.jpg',
            'assets/images/projects/valezo_splash.png',
          ],
        ),
        ProjectSubApp(
          name: 'Valezo Partner',
          subtitle: 'Partner & Destination Management App',
          appStoreUrl:
              'https://apps.apple.com/in/app/valezo-partner/id6803909319',
          playStoreUrl:
              'https://play.google.com/store/apps/details?id=com.sinon.valezo.partner&pcampaignid=web_share',
          screenshots: [
            'assets/images/projects/valezo_partner_portal.jpg',
            'assets/images/projects/valezo_partner_home.jpg',
            'assets/images/projects/valezo_partner_drivers.jpg',
            'assets/images/projects/valezo_partner_dashboard.png',
            'assets/images/projects/valezo_partner_destinations.png',
            'assets/images/projects/valezo_partner_profile.jpg',
            'assets/images/projects/valezo_partner_invitation.png',
            'assets/images/projects/valezo_partner_switcher.png',
          ],
        ),
        ProjectSubApp(
          name: 'Valezo Driver',
          subtitle: 'Driver & Live Trip Tracking App',
          appStoreUrl:
              'https://apps.apple.com/in/iphone/search?term=valezo%20driver',
          playStoreUrl:
              'https://play.google.com/store/apps/details?id=com.sinon.valezo.driver&pcampaignid=web_share',
          screenshots: [
            'assets/images/projects/valezo_driver_home.png',
            'assets/images/projects/valezo_driver_location.jpg',
            'assets/images/projects/valezo_driver_profile.png',
            'assets/images/projects/valezo_driver_invitations.png',
            'assets/images/projects/valezo_driver_login.png',
          ],
        ),
      ],
      highlights: [
        'Architected and developed a 3-app valet ecosystem covering Customer (Valezo), Merchant/Destination (Valezo Partner), and Valet Driver (Valezo Driver) workflows.',
        'Built real-time parking discovery, spot reservation, driver assignment, live location tracking, and SMS/WhatsApp invitations with push notifications (FCM).',
        'Delivered consistent, responsive cross-platform UI/UX across Android and iOS with role-based workflows and shared architectural modules.',
      ],
    ),
    ProjectModel(
      id: 'tourpothy',
      title: 'TourPothy',
      subtitle: 'Social Travel Discovery & Experience Sharing App',
      description:
          'Travel discovery and social storytelling application enabling explorers to personalize travel interests, share destination stories, connect with travel agents, and explore curated journeys.',
      categories: ['Mobile Applications'],
      techStack: ['Flutter', 'Dart', 'Social Auth', 'REST APIs', 'Firebase'],
      platforms: ['Android', 'iOS'],
      role: 'Senior Flutter Developer',
      appStoreUrl: 'https://apps.apple.com/in/iphone/search?term=tourpothy',
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.tourpothy&pcampaignid=web_share',
      previewImages: [
        'assets/images/projects/tourpothy_feed.jpg',
        'assets/images/projects/tourpothy_interests.jpg',
        'assets/images/projects/tourpothy_login.png',
        'assets/images/projects/tourpothy_splash.png',
      ],
      highlights: [
        'Built multi-provider social authentication (Google, Facebook, Apple, X, Email) and personalized interest onboarding across travel categories.',
        'Developed a responsive travel feed (For You / Following), story creation, travel agent discovery, and bookmarking workflows across Android and iOS.',
      ],
    ),
    ProjectModel(
      id: 'finerp-mechanic-performance',
      title: 'FinERP Mechanic Performance',
      subtitle: 'Garage Operations, Job Cards & VAT Accounting',
      description:
          'Developed an Android application using Kotlin to simplify and automate garage operations, including vehicle entry, service estimates, job cards, job costing, invoice generation, and VAT-enabled accounting.',
      categories: ['Mobile Applications', 'FinTech'],
      techStack: ['Kotlin', 'Android', 'MVVM', 'REST APIs'],
      platforms: ['Android'],
      role: 'Senior Android Developer',
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.mechcard',
      previewImages: [
        'assets/images/projects/finerp_face_recognition.jpg',
        'assets/images/projects/finerp_welcome_modal.jpg',
        'assets/images/projects/finerp_capture_face.png',
        'assets/images/projects/finerp_pin_capture.jpg',
      ],
      highlights: [
        'Developed an Android application using Kotlin to simplify and automate garage operations including vehicle entry, service estimates, job cards, and job costing.',
        'Implemented invoice generation, VAT-enabled accounting, and mechanic face-recognition verification workflows.',
        'Published FinERP Mechanic Performance (com.mechcard) to Google Play Store.',
      ],
    ),
    ProjectModel(
      id: 'souqkit',
      title: 'Souqkit',
      subtitle: 'E-Commerce Marketplace (Mobile & Web)',
      description:
          'Cross-platform e-commerce marketplace supporting product discovery, cart/checkout, favourites, vendor management, and order processing across Android, iOS, and Web.',
      categories: ['Mobile Applications', 'E-Commerce'],
      techStack: ['Flutter', 'Dart', 'Provider', 'Dio'],
      platforms: ['Android', 'iOS', 'Web'],
      role: 'Senior Flutter Developer',
      appStoreUrl: 'https://apps.apple.com/in/iphone/search?term=souqkit',
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.souqkit.app&pcampaignid=web_share',
      webUrl: 'https://souqkit.com/',
      previewImages: [
        'assets/images/projects/souqkit_home.png',
        'assets/images/projects/souqkit_product_detail.png',
        'assets/images/projects/souqkit_cart.png',
        'assets/images/projects/souqkit_favourites.png',
        'assets/images/projects/souqkit_login.png',
        'assets/images/projects/souqkit_splash.png',
      ],
      highlights: [
        'Built a cross-platform e-commerce marketplace supporting product discovery, cart/checkout, favourites, vendor management, and order processing.',
        'Developed reusable, responsive UI components and optimized API pagination, caching, and rendering performance.',
      ],
    ),
    ProjectModel(
      id: 'wonderful-group',
      title: 'Wonderful Group',
      subtitle: 'Enterprise / Multi-Module Application',
      description:
          'Scalable cross-platform enterprise application supporting multi-role business workflows across mobile and web with clean modular architecture.',
      categories: ['Enterprise', 'Mobile Applications'],
      techStack: ['Flutter', 'Dart', 'REST APIs', 'Role-Based Access'],
      platforms: ['Android', 'iOS', 'Web'],
      role: 'Senior Flutter Developer',
      previewImages: [
        'assets/images/projects/wonderful_dashboard.jpg',
        'assets/images/projects/wonderful_history.jpg',
        'assets/images/projects/wonderful_face_camera.jpg',
        'assets/images/projects/wonderful_face_required.png',
        'assets/images/projects/wonderful_login.png',
        'assets/images/projects/wonderful_splash.jpg',
      ],
      highlights: [
        'Developed a scalable cross-platform application for Wonderful Group supporting multi-role business workflows across mobile and web.',
        'Implemented clean modular architecture, API integrations, and responsive layouts tailored for enterprise usability.',
      ],
    ),
    ProjectModel(
      id: 'unipharma',
      title: 'Unipharma',
      subtitle: 'Enterprise Pharmaceutical Management System (Web & Mobile)',
      description:
          'Enterprise-grade responsive Web and Mobile application for pharmaceutical vendor and order management integrated with SAP APIs, bilingual English/Arabic support, and role-based access control (RBAC).',
      categories: ['Enterprise', 'Mobile Applications', 'Web Applications'],
      techStack: ['Flutter', 'Provider', 'Dio', 'SAP APIs', 'RBAC'],
      platforms: ['Android', 'iOS', 'Web'],
      role: 'Senior Flutter Developer',
      previewImages: [
        'assets/images/projects/unipharma_web_dashboard.png',
        'assets/images/projects/unipharma_home.jpg',
        'assets/images/projects/unipharma_mobile_sales_return.png',
        'assets/images/projects/unipharma_web_online_order.png',
        'assets/images/projects/unipharma_web_sales_return.png',
        'assets/images/projects/unipharma_mobile_login.png',
        'assets/images/projects/unipharma_mobile_language.png',
        'assets/images/projects/unipharma_mobile_onboarding_health.jpg',
        'assets/images/projects/unipharma_mobile_onboarding_rely.jpg',
        'assets/images/projects/unipharma_web_language.png',
        'assets/images/projects/unipharma_web_login.png',
        'assets/images/projects/unipharma_web_review.jpg',
      ],
      subApps: [
        ProjectSubApp(
          name: 'Web Application',
          subtitle: 'Responsive Web Portal — Dashboard, Online Order & Sales Return',
          isLandscape: true,
          screenshots: [
            'assets/images/projects/unipharma_web_dashboard.png',
            'assets/images/projects/unipharma_web_online_order.png',
            'assets/images/projects/unipharma_web_sales_return.png',
            'assets/images/projects/unipharma_web_review.jpg',
            'assets/images/projects/unipharma_web_language.png',
            'assets/images/projects/unipharma_web_login.png',
          ],
        ),
        ProjectSubApp(
          name: 'Mobile App',
          subtitle: 'Android & iOS App — Bilingual Onboarding, Orders & Sales Return',
          screenshots: [
            'assets/images/projects/unipharma_home.jpg',
            'assets/images/projects/unipharma_mobile_sales_return.png',
            'assets/images/projects/unipharma_mobile_language.png',
            'assets/images/projects/unipharma_mobile_onboarding_health.jpg',
            'assets/images/projects/unipharma_mobile_dashboard.jpg',
            'assets/images/projects/unipharma_mobile_onboarding_rely.jpg',
            'assets/images/projects/unipharma_mobile_login.png',
          ],
        ),
      ],
      highlights: [
        'Built a responsive enterprise Web and Mobile application for pharmaceutical vendor and order management integrated with SAP APIs.',
        'Implemented bilingual English/Arabic support, Online Order, Sales & Expiry Return tracking, Credit Summary dashboards, and role-based access control (RBAC).',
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
      platforms: ['Android', 'Web'],
      role: 'Senior Android Developer',
      webUrl: 'https://www.tutortod.com/en',
      previewImages: [
        'assets/images/projects/tutortod_account_type.jpg',
        'assets/images/projects/tutortod_phone_login.jpg',
        'assets/images/projects/tutortod_otp.jpg',
      ],
      highlights: [
        'Developed a real-time online tutoring platform featuring live video calling via Agora SDK and dual payment gateways (Stripe & PayPal).',
        'Implemented offline caching with Room, student/tutor onboarding, and OTP verification.',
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
      platforms: ['Android'],
      role: 'Flutter Developer',
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.inching.kogiarts&pcampaignid=web_share',
      previewImages: [
        'assets/images/projects/inching_home.png',
        'assets/images/projects/inching_goal_detail.png',
        'assets/images/projects/inching_drawer.jpg',
        'assets/images/projects/inching_login.png',
        'assets/images/projects/inching_splash.png',
      ],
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
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.horizzon.bigsuccess',
      previewImages: [
        'assets/images/projects/bigsuccess_top_courses.webp',
        'assets/images/projects/bigsuccess_home_coding.webp',
        'assets/images/projects/bigsuccess_home_english.webp',
        'assets/images/projects/bigsuccess_signin.webp',
        'assets/images/projects/bigsuccess_verify_number.jpg',
        'assets/images/projects/bigsuccess_otp.webp',
      ],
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
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.horizzon.khaturepair',
      previewImages: [
        'assets/images/projects/khatu_repair_welcome.jpg',
        'assets/images/projects/khatu_repair_home.jpg',
        'assets/images/projects/khatu_repair_details_list.png',
        'assets/images/projects/khatu_repair_service_details.jpg',
      ],
      highlights: [
        'Built a two-sided vehicle repair booking and mechanic order-management platform (Customer & Vendor apps).',
        'Architected with Kotlin and MVVM and published both Customer and Vendor apps to Google Play Store.',
      ],
    ),
  ];
}
