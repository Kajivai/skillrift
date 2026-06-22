class CloudModel {
  String? assetId;
  String? publicId;
  int? version;
  String? versionId;
  String? signature;
  int? width;
  int? height;
  String? format;
  String? resourceType;
  String? createdAt;
  int? bytes;
  String? type;
  String? etag;
  bool? placeholder;
  String? url;
  String? secureUrl;
  String? assetFolder;
  String? displayName;
  String? originalFilename;

  CloudModel({
    this.assetId,
    this.publicId,
    this.version,
    this.versionId,
    this.signature,
    this.width,
    this.height,
    this.format,
    this.resourceType,
    this.createdAt,
    this.bytes,
    this.type,
    this.etag,
    this.placeholder,
    this.url,
    this.secureUrl,
    this.assetFolder,
    this.displayName,
    this.originalFilename,
  });

  CloudModel.fromJson(Map<String, dynamic> json) {
    assetId = json['asset_id'];
    publicId = json['public_id'];
    version = json['version'];
    versionId = json['version_id'];
    signature = json['signature'];
    width = json['width'];
    height = json['height'];
    format = json['format'];
    resourceType = json['resource_type'];
    createdAt = json['created_at'];
    bytes = json['bytes'];
    type = json['type'];
    etag = json['etag'];
    placeholder = json['placeholder'];
    url = json['url'];
    secureUrl = json['secure_url'];
    assetFolder = json['asset_folder'];
    displayName = json['display_name'];
    originalFilename = json['original_filename'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['asset_id'] = this.assetId;
    data['public_id'] = this.publicId;
    data['version'] = this.version;
    data['version_id'] = this.versionId;
    data['signature'] = this.signature;
    data['width'] = this.width;
    data['height'] = this.height;
    data['format'] = this.format;
    data['resource_type'] = this.resourceType;
    data['created_at'] = this.createdAt;
    data['bytes'] = this.bytes;
    data['type'] = this.type;
    data['etag'] = this.etag;
    data['placeholder'] = this.placeholder;
    data['url'] = this.url;
    data['secure_url'] = this.secureUrl;
    data['asset_folder'] = this.assetFolder;
    data['display_name'] = this.displayName;
    data['original_filename'] = this.originalFilename;
    return data;
  }
}
