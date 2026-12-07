import 'package:adel_ehab_trile_a/Models/profile_model.dart';
import 'package:adel_ehab_trile_a/Services/profile_services.dart';
import 'package:flutter/material.dart';

class ProfileProvider extends ChangeNotifier {
  ProfileModel? model;
  bool isLoading = false;
  bool isSaving = false;
  String? error;

  Future<void> getallprofile() async {
    isLoading = true;
    error = null;
    notifyListeners();
    try {
      model = await ProfileServices.getprofile();
    } catch (error) {
      this.error = error.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateprofile({
    required String name,
    required String email,
    required String phone,
    required String image,
  }) async {
    isSaving = true;
    notifyListeners();
    try {
      await ProfileServices.updateprofile(
        name: name,
        email: email,
        phone: phone,
        image: image,
      );
      await getallprofile();
    } finally {
      isSaving = false;
      notifyListeners();
    }
  }
}
