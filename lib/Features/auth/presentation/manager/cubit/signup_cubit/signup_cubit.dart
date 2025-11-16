import 'package:asfarnna/Features/auth/data/model/signup_model.dart';
import 'package:asfarnna/Features/auth/data/repo/signup_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'signup_state.dart';

class SignupCubit extends Cubit<SignupState> {
  final SignupRepo signupRepo;

  SignupCubit(this.signupRepo) : super(SignupInitial());

  Future<void> signup(SignupModel model) async {
    emit(SignupLoading());

    final result = await signupRepo.signup(model);

    result.fold(
      (error) => emit(SignupFailure(error)),
      (data) => emit(SignupSuccess(data)),
    );
  }
}
