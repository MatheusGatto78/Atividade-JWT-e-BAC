class Course {
  final String id;
  final String name;
  final String desc;
  final double price;
  final String? ownerId;

  Course({
    required this.id,
    required this.name,
    required this.desc,
    required this.price,
    this.ownerId,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      desc: json['desc'] ?? '',
      price: (json['price'] ?? 0.0).toDouble(),
      ownerId: json['ownerId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'desc': desc,
      'price': price,
      'ownerId': ownerId,
    };
  }
}