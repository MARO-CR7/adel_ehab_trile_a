import 'package:adel_ehab_trile_a/Models/profile_model.dart';
import 'package:adel_ehab_trile_a/Services/baseUrl.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileServices {
  static Dio dio = Dio();
  static Future<ProfileModel> getprofile() async {
    try {
      SharedPreferences prf = await SharedPreferences.getInstance();
      String? token = prf.getString("token");

      Response response = await dio.get(
        "$baseUrl/Profile",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      return ProfileModel.fromjson(response.data);
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (error) {
      throw Exception("error {$error.toString()}");
    }
  }

  static Future<void> updateprofile({
    required String name,
    required String email,
    required String phone,
    required String image,
  }) async {
    try {
      SharedPreferences prf = await SharedPreferences.getInstance();
      String? token = prf.getString("token");

      await dio.put(
        "$baseUrl/Profile",
        data: {"name": name, "email": email, "phone": phone, "image": image},
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (error) {
      throw Exception("error {$error.toString()}");
    }
  }

}