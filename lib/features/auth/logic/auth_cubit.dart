import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  int currentStep = 0;

  // Controllers for Sign Up
  final TextEditingController signupNameEnController = TextEditingController();
  final TextEditingController signupNameArController = TextEditingController();
  final TextEditingController signupPhoneController = TextEditingController();
  final TextEditingController signupEmailController = TextEditingController();
  final TextEditingController signupPasswordController = TextEditingController();
  final TextEditingController signupConfirmPasswordController = TextEditingController();

  // Controllers for Login
  final TextEditingController loginEmailController = TextEditingController();
  final TextEditingController loginPasswordController = TextEditingController();

  final signupFormKeyStep1 = GlobalKey<FormState>();
  final signupFormKeyStep2 = GlobalKey<FormState>();

  bool isAgreedToTerms = false;

  void nextStep() {
    if (currentStep == 0) {
      if (signupFormKeyStep1.currentState!.validate()) {
        currentStep++;
        emit(SignUpStepChanged(currentStep));
      }
    } else if (currentStep == 1) {
      if (signupFormKeyStep2.currentState!.validate()) {
        currentStep++;
        emit(SignUpStepChanged(currentStep));
      }
    }
  }

  void previousStep() {
    if (currentStep > 0) {
      currentStep--;
      emit(SignUpStepChanged(currentStep));
    }
  }

  void updateAgreement(bool value) {
    isAgreedToTerms = value;
    emit(AuthValidationChanged(isAgreedToTerms));
  }

  void login() {
    emit(AuthLoading());
    // Simulate login
    Future.delayed(const Duration(seconds: 2), () {
      emit(AuthSuccess());
    });
  }

  void signUp() {
    if (!isAgreedToTerms) return;
    emit(AuthLoading());
    // Simulate sign up
    Future.delayed(const Duration(seconds: 2), () {
      emit(AuthSuccess());
    });
  }

  @override
  Future<void> close() {
    signupNameEnController.dispose();
    signupNameArController.dispose();
    signupPhoneController.dispose();
    signupEmailController.dispose();
    signupPasswordController.dispose();
    signupConfirmPasswordController.dispose();
    loginEmailController.dispose();
    loginPasswordController.dispose();
    return super.close();
  }
}
