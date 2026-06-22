import 'dart:io';

class FreelancerModel {
  String? fullName;
  String? email;
  String? password;
  String? phone;
  String? province;
  String? district;
  String? profilePic;
  int? id;
  String? title;
  String? bio;
  List<String>? languages;
  List<String>? skills;
  String? experience;
  double? rate;
  String? workCategories;
  String? availability;
  String? workHours;
  String? workType;
  String? paymentMethod;
  String? currency;
  double? salary;
  String? education;
  String? certifications;
  List<String>? projectLinks;
  String? portfolio;
  String? govID;
  String? citizenshipNumber;
  int? points;
  String? lastPointReset;
  String? status;
  String? rejectedFields;

  FreelancerModel({
    this.fullName,
    this.email,
    this.password,
    this.phone,
    this.province,
    this.district,
    this.profilePic,
    this.title,
    this.bio,
    this.languages,
    this.skills,
    this.experience,
    this.rate,
    this.workCategories,
    this.availability,
    this.workHours,
    this.workType,
    this.paymentMethod,
    this.currency,
    this.salary,
    this.education,
    this.certifications,
    this.projectLinks,
    this.portfolio,
    this.govID,
    this.citizenshipNumber,
    this.points,
    this.lastPointReset,
    this.status,
    this.rejectedFields,
    this.id,
  });

  FreelancerModel.fromJson(Map<String, dynamic> json) {
    fullName = json['fullName'];
    email = json['email'];
    password = json['password'];
    phone = json['phone'];
    province = json['province'];
    district = json['district'];
    profilePic = json['profilePic'];
    title = json['title'];
    bio = json['bio'];
    languages = json['languages'];
    skills = json['skills'];
    experience = json['experience'];
    rate = json['rate'];
    workCategories = json['workCategories'];
    availability = json['availability'];
    workHours = json['workHours'];
    workType = json['workType'];
    paymentMethod = json['paymentMethod'];
    currency = json['currency'];
    salary = json['salary'];
    education = json['education'];
    certifications = json['certifications'];
    projectLinks = json['projectLinks'];
    portfolio = json['portfolio'];
    govID = json['govID'];
    citizenshipNumber = json['citizenshipNumber'];
    points = json['points'];
    lastPointReset = json['lastPointReset'];
    status = json['status'];
    id = json['id'];
    rejectedFields = json['rejectedFields'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['fullName'] = this.fullName;
    data['email'] = this.email;
    data['password'] = this.password;
    data['phone'] = this.phone;
    data['province'] = this.province;
    data['district'] = this.district;
    data['profilePic'] = this.profilePic;
    data['title'] = this.title;
    data['bio'] = this.bio;
    data['languages'] = this.languages;
    data['skills'] = this.skills;
    data['experience'] = this.experience;
    data['rate'] = this.rate;
    data['workCategories'] = this.workCategories;
    data['availability'] = this.availability;
    data['workHours'] = this.workHours;
    data['workType'] = this.workType;
    data['paymentMethod'] = this.paymentMethod;
    data['currency'] = this.currency;
    data['salary'] = this.salary;
    data['education'] = this.education;
    data['certifications'] = this.certifications;
    data['projectLinks'] = this.projectLinks;
    data['portfolio'] = this.portfolio;
    data['govID'] = this.govID;
    data['citizenshipNumber'] = this.citizenshipNumber;
    data['points'] = this.points;
    data['lastPointReset'] = this.lastPointReset;
    data['status'] = this.status;
    data['id'] = this.id;
    data['rejectedFields'] = this.rejectedFields;
    return data;
  }
}
