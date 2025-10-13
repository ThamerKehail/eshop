class UpdateProfileRequest {
  String name;
  String email;

  UpdateProfileRequest({required this.name, required this.email});

  Map<String, dynamic> toJson() {
    return {'name': name, 'email': email};
  }
}
