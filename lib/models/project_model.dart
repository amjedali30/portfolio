class ProjectModel {
  final String title;
  final String description;
  final List<String> techStack;
  final String? imageUrl;
  final String? githubUrl;
  final String? liveDemoUrl;

  ProjectModel({
    required this.title,
    required this.description,
    required this.techStack,
    this.imageUrl,
    this.githubUrl,
    this.liveDemoUrl,
  });
}

final List<ProjectModel> projects = [
  ProjectModel(
    title: "Scale-up Business Builder",
    description:
        "Enterprise CRM & ERP solution with HR, Project Management, and Lead Handling modules. Includes attendance tracking with location and automated communication.",
    techStack: ["Flutter", "Firebase", "REST API", "Background Services"],
    imageUrl: "assets/projects/scaleup_4.png", // Dashboard image
    githubUrl:
        "https://play.google.com/store/apps/details?id=luzidcraft.scaleup_business_builder",
    liveDemoUrl:
        "https://apps.apple.com/us/app/scaleup-business-builder/id6460892320",
  ),
  ProjectModel(
    title: "Oro App",
    description:
        "Jewelry management app with customer registration, transaction tracking, and savings scheme management.",
    techStack: ["Flutter", "Firebase", "WhatsApp API"],
    imageUrl: "https://via.placeholder.com/600x400/161618/3B82F6?text=Oro+App",
    githubUrl: "https://github.com",
    liveDemoUrl: "https://demo.com",
  ),
  ProjectModel(
    title: "Angadi App",
    description:
        "Classifieds platform for posting ads, descriptions, and prices with geo-location based search.",
    techStack: ["Flutter", "Firebase", "GeoFlutterFire"],
    imageUrl:
        "https://via.placeholder.com/600x400/161618/3B82F6?text=Angadi+App",
    githubUrl: "https://github.com",
    liveDemoUrl: "https://demo.com",
  ),
  ProjectModel(
    title: "Hi P R O",
    description:
        "Public relations management app for tracking visa applications, certificate attestation, and document renewals.",
    techStack: ["Flutter", "REST API", "Push Notifications"],
    imageUrl: "https://via.placeholder.com/600x400/161618/3B82F6?text=Hi+PRO",
    githubUrl: "https://github.com",
    liveDemoUrl: "https://demo.com",
  ),
  ProjectModel(
    title: "E-commerce App",
    description:
        "Feature-rich platform with dynamic product listings, cart functionality, and secure payment integration.",
    techStack: ["Flutter", "Firebase", "REST API", "Razorpay"],
    imageUrl:
        "https://via.placeholder.com/600x400/161618/3B82F6?text=E-commerce",
    githubUrl: "https://github.com",
    liveDemoUrl: "https://demo.com",
  ),
];
