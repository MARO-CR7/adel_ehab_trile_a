class ProfileModel {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String image;

  ProfileModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.image,
  });

  factory ProfileModel.fromjson(Map<String, dynamic> json) {
    final data = Map<String, dynamic>.from(json["data"] ?? json);
    return ProfileModel(
      id: int.tryParse(data["id"]?.toString() ?? "") ?? 0,
      name: data["name"]?.toString() ?? "",
      email: data["email"]?.toString() ?? "",
      phone: data["phone"]?.toString() ?? "",
      image: data["image"]?.toString() ?? "",
    );
  }
}
