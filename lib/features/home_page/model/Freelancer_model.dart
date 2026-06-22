class FreelancerModel {
  String? role;
  User? user;

  FreelancerModel({this.role, this.user});

  FreelancerModel.fromJson(Map<String, dynamic> json) {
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
  int? id;
  String? fullName;
  String? email;
  String? phone;
  String? province;
  String? district;
  String? profilePic;
  String? title;
  String? bio;
  String? languages;
  String? skills;
  int? experience;
  int? rate;
  String? workCategories;
  String? availability;
  String? workHours;
  String? workType;
  String? paymentMethod;
  String? currency;
  String? education;
  String? certifications;
  String? projectLinks;
  String? portfolio;
  String? govID;
  int? points;
  String? lastPointReset;
  String? citizenshipNumber;
  String? createdAt;
  String? status;
  String? rejectedFields;
  int? salary;
  int? activeJobs;

  User({
    this.id,
    this.fullName,
    this.email,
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
    this.education,
    this.certifications,
    this.projectLinks,
    this.portfolio,
    this.govID,
    this.points,
    this.lastPointReset,
    this.citizenshipNumber,
    this.createdAt,
    this.status,
    this.rejectedFields,
    this.salary,
    this.activeJobs,
  });

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fullName = json['fullName'];
    email = json['email'];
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
    education = json['education'];
    certifications = json['certifications'];
    projectLinks = json['projectLinks'];
    portfolio = json['portfolio'];
    govID = json['govID'];
    points = json['points'];
    lastPointReset = json['last_point_reset'];
    citizenshipNumber = json['citizenshipNumber'];
    createdAt = json['created_at'];
    status = json['status'];
    rejectedFields = json['rejected_fields'];
    salary = json['salary'];
    activeJobs = json['active jobs'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['fullName'] = this.fullName;
    data['email'] = this.email;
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
    data['education'] = this.education;
    data['certifications'] = this.certifications;
    data['projectLinks'] = this.projectLinks;
    data['portfolio'] = this.portfolio;
    data['govID'] = this.govID;
    data['points'] = this.points;
    data['last_point_reset'] = this.lastPointReset;
    data['citizenshipNumber'] = this.citizenshipNumber;
    data['created_at'] = this.createdAt;
    data['status'] = this.status;
    data['rejected_fields'] = this.rejectedFields;
    data['salary'] = this.salary;
    data['active jobs'] = this.activeJobs;
    return data;
  }
}
