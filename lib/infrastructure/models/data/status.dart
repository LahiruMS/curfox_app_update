class Status {
  final String key;
  final String name;
  final String description;
  final String color;
  final String createdAt;
  final String updatedAt;

  Status(
      {required this.key,
      required this.name,
      required this.description,
      required this.color,
      required this.createdAt,
      required this.updatedAt});

  factory Status.fromJson(Map<String, dynamic> json) => _$StatusFromJson(json);
}

Status _$StatusFromJson(Map<String, dynamic> json) {
  return Status(
    key: json['key'],
    name: json['name'],
    description: json['description'],
    color: json['color'],
    createdAt: json['created_at'],
    updatedAt: json['updated_at'],
  );
}
