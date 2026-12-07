import 'package:adel_ehab_trile_a/Models/auth_model.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthServices {
  static Dio dio = Dio();
  AuthModel? auth;
  static Future<AuthModel> login({
    required String email,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "https://notesapiapp.runasp.net/api/Auth/login",
        data: {"Email": email, "Password": password},
      );
      AuthModel auth = AuthModel.fromJson(response.data);
      if (auth.status) {
        SharedPreferences prf = await SharedPreferences.getInstance();
        await prf.setString("token", auth.data!["token"]);
      }
      print(response.data["data"]["token"]);
      return auth;
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (error) {
      throw Exception("error ${error.toString()}");
    }
  }

  static Future<AuthModel> sign({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "https://notesapiapp.runasp.net/api/Auth/register",
        data: {
          "name": name,
          "Email": email,
          "Phone": phone,
          "Password": password,
        },
      );
      return AuthModel.fromJson(response.data);
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (error) {
      throw Exception("error ${error.toString()}");
    }
  }
}
