class ClientModel {
  int? id;
  String? fullName;
  String? email;
  String? password;
  String? phone;
  String? province;
  String? district;
  String? companyName;
  String? about;
  String? profilePic;
  String? status;
  String? rejectedFields;

  ClientModel({
    this.fullName,
    this.email,
    this.password,
    this.phone,
    this.province,
    this.district,
    this.companyName,
    this.about,
    this.profilePic,
    this.status,
    this.rejectedFields,
    this.id,
  });

  ClientModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fullName = json['fullName'];
    email = json['email'];
    password = json['password'];
    phone = json['phone'];
    province = json['province'];
    district = json['district'];
    companyName = json['companyName'];
    about = json['about'];
    profilePic = json['profilePic'];
    status = json['status'];
    rejectedFields = json['rejectedFields'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['fullName'] = this.fullName;
    data['email'] = this.email;
    data['password'] = this.password;
    data['phone'] = this.phone;
    data['province'] = this.province;
    data['district'] = this.district;
    data['companyName'] = this.companyName;
    data['about'] = this.about;
    data['profilePic'] = this.profilePic;
    data['status'] = this.status;
    data['rejectedFields'] = this.rejectedFields;
    return data;
  }
}
