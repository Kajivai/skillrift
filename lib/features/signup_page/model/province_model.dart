class ProvinceModel {
  List<Provinces>? provinces;

  ProvinceModel({this.provinces});

  ProvinceModel.fromJson(Map<String, dynamic> json) {
    if (json['provinces'] != null) {
      provinces = <Provinces>[];
      json['provinces'].forEach((v) {
        provinces!.add(new Provinces.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.provinces != null) {
      data['provinces'] = this.provinces!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Provinces {
  int? provinceId;
  String? provinceName;

  Provinces({this.provinceId, this.provinceName});

  Provinces.fromJson(Map<String, dynamic> json) {
    provinceId = json['province_id'];
    provinceName = json['province_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['province_id'] = this.provinceId;
    data['province_name'] = this.provinceName;
    return data;
  }
}
