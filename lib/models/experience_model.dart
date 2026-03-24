class ExperienceModel {
  final String title;
  final String company;
  final String period;
  final String description;

  ExperienceModel({
    required this.title,
    required this.company,
    required this.period,
    required this.description,
  });
}

final List<ExperienceModel> experiences = [
  ExperienceModel(
    title: "Flutter Developer",
    company: "LuzidCreaft Business Solution",
    period: "March 2022 - Present",
    description:
        "Developed and maintained cross-platform apps for Android and iOS. Integrated RESTful APIs, designed modular architecture using Provider, and implemented feature flags via Firebase and REST APIs.",
  ),
  ExperienceModel(
    title: "PHP Intern",
    company: "ZALIYO Technologies pvt Ltd",
    period: "Feb 2018 - June 2018",
    description:
        "4-month training in PHP development at Kozhikode. Gained initial experience in backend logic and web development principles.",
  ),
  ExperienceModel(
    title: "Bsc Computer Science",
    company: "A V Abdurahiman Haji Arts & Science College",
    period: "2014 - 2017",
    description:
        "Studied core computer science concepts, data structures, and algorithms.",
  ),
];
