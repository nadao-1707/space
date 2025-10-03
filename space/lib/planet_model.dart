class Planet {
  String name;
  String title;
  String image;
  String about;
  String? distanceFromSun;
  String? distanceFromEarth;
  String lengthOfDay;
  String orbitalPeriod;
  String radius;
  String mass;
  String gravity;
  String surfaceArea;

  Planet({
    required this.name,
    required this.title,
    required this.image,
    required this.about,
    required this.mass,
    this.distanceFromSun,
    this.distanceFromEarth,
    required this.gravity,
    required this.lengthOfDay,
    required this.orbitalPeriod,
    required this.radius,
    required this.surfaceArea,
  });
}
