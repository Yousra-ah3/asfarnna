import 'package:dartz/dartz.dart';
import '../model/signup_model.dart';

abstract class SignupRepo {
  Future<Either<String, SignupModel>> signup(SignupModel userData);
}
