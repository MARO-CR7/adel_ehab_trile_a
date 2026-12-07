import 'package:adel_ehab_trile_a/Models/note_model.dart';
import 'package:adel_ehab_trile_a/Services/baseUrl.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NoteServices {
  static Dio dio = Dio();
  static Future<NoteList> Getnotes() async {
    try {
      SharedPreferences prf = await SharedPreferences.getInstance();
      String? token = prf.getString("token");

      Response response = await dio.get(
        "$baseUrl/Notes",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      print(response.data);
      return NoteList.fromJson(response.data);
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (error) {
      throw Exception("error {$error.toString()}");
    }
  }

  static Future<void> addNote({
    required String description,
    required String title,
  }) async {
    try {
      SharedPreferences prf = await SharedPreferences.getInstance();
      String? token = prf.getString("token");

      Response response = await dio.post(
        "$baseUrl/Notes",
        data: {"title": title, "description": description},
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (error) {
      throw Exception("error {$error.toString()}");
    }
  }

  static Future<void> deletnote({required int id}) async {
    try {
      SharedPreferences prf = await SharedPreferences.getInstance();
      String? token = prf.getString("token");

      await dio.delete(
        "$baseUrl/Notes/$id",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (error) {
      throw Exception("error {$error.toString()}");
    }
  }
}
