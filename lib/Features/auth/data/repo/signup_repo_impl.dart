import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../model/signup_model.dart';
import 'signup_repo.dart';

class SignupRepoImpl implements SignupRepo {
  final Dio dio;

  SignupRepoImpl(this.dio);

  @override
  Future<Either<String, SignupModel>> signup(SignupModel userData) async {
    const String url = "/signup"; // غيّريه لاحقًا فقط

    try {
      final response = await dio.post(url, data: userData.toJson());

      if (response.statusCode == 200 || response.statusCode == 201) {
        return Right(SignupModel.fromJson(response.data));
      } else {
        return Left(response.data?['message'] ?? "فشل التسجيل");
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError) {
        return const Left("لا يوجد اتصال بالإنترنت");
      } else if (e.type == DioExceptionType.receiveTimeout ||
                 e.type == DioExceptionType.sendTimeout) {
        return const Left("انتهى وقت الاتصال بالخادم");
      } else if (e.response != null) {
        return Left(e.response?.data?['message'] ?? "خطأ في البيانات");
      } else {
        return const Left("حدث خطأ أثناء الاتصال بالسيرفر");
      }
    } catch (e) {
      return Left("خطأ غير متوقع: $e");
    }
  }
}
