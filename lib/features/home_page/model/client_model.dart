class ClientModel {
  String? role;
  User? user;

  ClientModel({this.role, this.user});

  ClientModel.fromJson(Map<String, dynamic> json) {
    role = json['role'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['role'] = this.role;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    return data;
  }
}

class User {
  String? clientId;
  String? fullName;
  String? email;
  String? phone;
  String? companyName;
  String? about;
  String? province;
  String? district;
  String? profilePic;
  String? createdAt;
  String? status;
  Null? rejectedFields;

  User({
    this.clientId,
    this.fullName,
    this.email,
    this.phone,
    this.companyName,
    this.about,
    this.province,
    this.district,
    this.profilePic,
    this.createdAt,
    this.status,
    this.rejectedFields,
  });

  User.fromJson(Map<String, dynamic> json) {
    clientId = json['client_id'];
    fullName = json['full_name'];
    email = json['email'];
    phone = json['phone'];
    companyName = json['company_name'];
    about = json['about'];
    province = json['province'];
    district = json['district'];
    profilePic = json['profile_pic'];
    createdAt = json['created_at'];
    status = json['status'];
    rejectedFields = json['rejected_fields'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['client_id'] = this.clientId;
    data['full_name'] = this.fullName;
    data['email'] = this.email;
    data['phone'] = this.phone;
    data['company_name'] = this.companyName;
    data['about'] = this.about;
    data['province'] = this.province;
    data['district'] = this.district;
    data['profile_pic'] = this.profilePic;
    data['created_at'] = this.createdAt;
    data['status'] = this.status;
    data['rejected_fields'] = this.rejectedFields;
    return data;
  }
}
