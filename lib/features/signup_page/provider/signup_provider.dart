import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mask_input_formatter/mask_input_formatter.dart';
import 'package:skillrift/cores/response/api_response.dart';
import 'package:skillrift/cores/utils/api_status_utils.dart';
import 'package:skillrift/cores/utils/local_storage.dart';
import 'package:skillrift/cores/utils/status_util.dart';
import 'package:skillrift/features/signup_page/model/client_model.dart';
import 'package:skillrift/features/signup_page/model/cloud_model.dart';
import 'package:skillrift/features/signup_page/model/district_model.dart';
import 'package:skillrift/features/signup_page/model/freelancer_model.dart';
import 'package:skillrift/features/signup_page/model/province_model.dart';
import 'package:skillrift/features/signup_page/service/signup_service.dart';
import 'package:skillrift/features/signup_page/service/signup_service_impl.dart';

class SignupProvider extends ChangeNotifier {
  int step = 0;

  String? province,
      district,
      workCategory,
      availability,
      wrokPreference,
      paymentMethod;
  Districts? districtValue;
  List<String> languageList = [];
  List<String> skillList = [];
  List<String> workCategoryList = [];
  List<String> projectLinkList = [];
  // controllers
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController cpasswordController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController citizenNOController = TextEditingController();
  TextEditingController titleController = TextEditingController();
  TextEditingController bioController = TextEditingController();
  TextEditingController languageController = TextEditingController();
  TextEditingController skillsController = TextEditingController();
  TextEditingController yoeController = TextEditingController();
  TextEditingController rateController = TextEditingController();
  TextEditingController linksController = TextEditingController();
  TextEditingController qualificationController = TextEditingController();
  TextEditingController institutionController = TextEditingController();
  TextEditingController workHourController = TextEditingController();
  TextEditingController workcategoryController = TextEditingController();
  TextEditingController curencyPreferenceController = TextEditingController();

  // formatters
  MaskInputFormatter citizenFormatter = MaskInputFormatter(
    mask: '##-##-##-#####', // ✅ format: 12-12-12-12345
  );
  MaskInputFormatter yoeFormatter = MaskInputFormatter(
    mask: '##', //
  );
  MaskInputFormatter workHourFormatter = MaskInputFormatter(
    mask: '##:##-##:##',
  );

  FreelancerModel freelancerInfo = FreelancerModel();
  ClientModel clientInfo = ClientModel();
  String? formTitle;
  Icon? titleIcon;

  void gotoStep(int num, String title, Icon icon) {
    step = num;
    formTitle = title;
    titleIcon = icon;
    notifyListeners();
  }

  void updateStep() {
    step++;
    notifyListeners();
  }

  void stepBack() {
    step--;
    notifyListeners();
  }

  bool isvisible = false;
  void visibility() {
    if (isvisible) {
      isvisible = false;
    } else {
      isvisible = true;
    }
    notifyListeners();
  }

  StatusUtil status = StatusUtil.none;
  void setStatus(StatusUtil updatedStatus) {
    status = updatedStatus;
    notifyListeners();
  }

  List<Provinces> provinceList = [];
  SignupService signupService = SignupServiceImpl();
  Future<void> getProvinces() async {
    setStatus(StatusUtil.loading);
    ApiResponse<List<Provinces>> response = await signupService.getProvinces();
    if (response.success) {
      provinceList = response.data!;
      setStatus(StatusUtil.success);
    } else {
      setStatus(StatusUtil.error);
    }
    curencyPreferenceController.text = "NPR";
    freelancerInfo.currency = curencyPreferenceController.text;
    notifyListeners();
  }

  String? role;

  Future<void> getWorkCategory() async {
    setStatus(StatusUtil.loading);
    ApiResponse<List<String>> response = await signupService.getWorkCategory();
    if (response.success) {
      workCategoryList = response.data!;
      workCategoryList.add("Other");
      setStatus(StatusUtil.success);
    } else {
      setStatus(StatusUtil.error);
    }
    notifyListeners();
  }

  List<Districts> districtList = [];
  Future<void> getDistricts(int id) async {
    setStatus(StatusUtil.loading);
    ApiResponse<List<Districts>> response = await signupService.getDistricts(
      id,
    );
    if (response.success) {
      districtList = response.data!;
      setStatus(StatusUtil.success);
    } else {
      setStatus(StatusUtil.error);
    }
    notifyListeners();
  }

  void clearDistrictSelection() {
    districtValue = null;
    districtList.clear();
    notifyListeners();
  }

  File? portfolio, citizenship;
  String? portfolioName, citizenshipName;
  bool hasPortfolioFile = false, hasCitizenshipFile = false;

  Future<void> pickPortfolio() async {
    final result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'jpg', 'png'],
    );

    if (result?.files.single.path != null) {
      portfolio = File(result!.files.single.path!);
      portfolioName = result.files.single.name;
      hasPortfolioFile = true;

      await uploadFile(portfolio!, "files/portfolio");

      notifyListeners();
    }
  }

  Future<void> pickCitizenship() async {
    final result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'jpg', 'png'],
    );

    if (result?.files.single.path != null) {
      citizenship = File(result!.files.single.path!);
      citizenshipName = result.files.single.name;
      hasCitizenshipFile = true;

      await uploadFile(citizenship!, "files/govId");

      notifyListeners();
    }
  }

  StatusUtil cloudStatus = StatusUtil.none;
  void setCouldStatus(StatusUtil status) {
    cloudStatus = status;
    notifyListeners();
  }

  Future<void> uploadFile(File file, String folder) async {
    setCouldStatus(StatusUtil.loading);
    ApiResponse<CloudModel> response = await signupService.uploadFilesToCloud(
      file,
      folder,
    );
    if (response.success) {
      String path = response.data!.publicId!;
      List<String> pathparts = path.split("/");

      // Get the middle part (index 1)
      String path1 = pathparts[1];
      String path2 = pathparts[2];
      if (path1 == "profilePics" && role == "FREELANCER") {
        freelancerInfo.profilePic = response.data!.secureUrl;
      } else if (path1 == "profilePics" && role == "CLIENT") {
        clientInfo.profilePic = response.data!.secureUrl;
      } else if (path1 == "files" && path2 == "portfolio") {
        freelancerInfo.portfolio = response.data!.secureUrl;
      } else {
        freelancerInfo.govID = response.data!.secureUrl;
      }
    } else {
      setCouldStatus(StatusUtil.error);
    }
    notifyListeners();
  }

  File? imagedetect;
  String? result, imageDetectMsg;

  final ImagePicker pickerdector = ImagePicker();

  final FaceDetector _faceDetector = FaceDetector(
    options: FaceDetectorOptions(
      enableClassification: true,
      enableContours: true,
      enableTracking: true,
      performanceMode: FaceDetectorMode.accurate,
    ),
  );
  Future<void> pickImageForDetection() async {
    try {
      final pickedFile = await pickerdector.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );

      if (pickedFile == null) {
        result = "No image selected";
        notifyListeners();
        return;
      }

      imagedetect = File(pickedFile.path);

      result = await validateKycPhoto();
      if (result != "VALID") {
        imagedetect = null;
      } else {
        uploadFile(imagedetect!, "profilePics");
      }
      notifyListeners();
    } catch (e) {
      result = "Failed to capture image";
      notifyListeners();
    }
  }

  Future<String> validateKycPhoto() async {
    if (imagedetect == null) {
      return "No image selected";
    }

    final inputImage = InputImage.fromFile(imagedetect!);

    final List<Face> faces = await _faceDetector.processImage(inputImage);

    // No face
    if (faces.isEmpty) {
      return "No face detected";
    }

    // Multiple faces
    if (faces.length > 1) {
      return "Multiple faces detected";
    }

    final Face face = faces.first;

    // Face size validation
    if (face.boundingBox.width < 150 || face.boundingBox.height < 150) {
      return "Move closer to the camera";
    }

    // Looking left/right
    if ((face.headEulerAngleY ?? 0).abs() > 15) {
      return "Please look straight at the camera";
    }

    // Head tilted
    if ((face.headEulerAngleZ ?? 0).abs() > 15) {
      return "Keep your head straight";
    }

    // Eyes open
    final leftEye = face.leftEyeOpenProbability ?? 1;
    final rightEye = face.rightEyeOpenProbability ?? 1;

    if (leftEye < 0.5 || rightEye < 0.5) {
      return "Please keep both eyes open";
    }

    return "VALID";
  }

  String? successMsg, errorMsg;
  Future<void> registerUser() async {
    setStatus(StatusUtil.loading);
    if (role == "FREELANCER") {
      ApiResponse<FreelancerModel> response = await signupService
          .registerFreelancer(freelancerInfo);
      if (response.success) {
        await LocalStorage.saveInt(LocalStorage.id, response.data!.id!);
        successMsg = response.message;
        setStatus(StatusUtil.success);
      } else {
        errorMsg = response.message;
        setStatus(StatusUtil.error);
      }
    } else if (role == "CLIENT") {
      await registerClient();
    }
    notifyListeners();
  }

  Future<void> registerClient() async {
    ApiResponse<ClientModel> response = await signupService.registerClient(
      clientInfo,
    );
    if (response.success) {
      await LocalStorage.saveInt(LocalStorage.id, response.data!.id!);
      successMsg = response.message;
      setStatus(StatusUtil.success);
    } else {
      errorMsg = response.message;
      setStatus(StatusUtil.error);
    }
  }
}
