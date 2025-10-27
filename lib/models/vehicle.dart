class Vehicle {
  final int id;
  final String name;
  final int mileage;
  final int year;
  final int age;
  final String colorCode;

  Vehicle({
    required this.id,
    required this.name,
    required this.mileage,
    required this.year,
    required this.age,
    required this.colorCode,
  });

  factory Vehicle.fromJson(Map<String, dynamic> json) {
    return Vehicle(
      id: json['id'],
      name: json['name'],
      mileage: json['mileage'],
      year: json['year'],
      age: json['age'],
      colorCode: json['color_code'],
    );
  }
}
