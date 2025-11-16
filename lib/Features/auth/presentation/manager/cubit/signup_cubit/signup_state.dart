

import 'package:asfarnna/Features/auth/data/model/signup_model.dart';

abstract class SignupState {}

class SignupInitial extends SignupState {}

class SignupLoading extends SignupState {}

class SignupSuccess extends SignupState {
  final SignupModel user;
  SignupSuccess(this.user);
}

class SignupFailure extends SignupState {
  final String error;
  SignupFailure(this.error);
}
