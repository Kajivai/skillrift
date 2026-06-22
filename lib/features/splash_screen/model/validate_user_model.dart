class ValidateUserModel {
  int? id;
  String? email;
  String? role;
  int? exp;
  int? expiresInSeconds;

  ValidateUserModel({
    this.id,
    this.email,
    this.role,
    this.exp,
    this.expiresInSeconds,
  });

  ValidateUserModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    email = json['email'];
    role = json['role'];
    exp = json['exp'];
    expiresInSeconds = json['expires_in_seconds'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['email'] = this.email;
    data['role'] = this.role;
    data['exp'] = this.exp;
    data['expires_in_seconds'] = this.expiresInSeconds;
    return data;
  }
}
