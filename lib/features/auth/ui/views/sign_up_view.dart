import 'package:ebook/features/auth/logic/auth_cubit.dart';
import 'package:ebook/features/auth/ui/widgets/sign_up_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});
  static const String routeName = '/sign-up';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(),
      child: const Scaffold(
        backgroundColor: Color(0xFFF8FAFC),
        body: SignUpViewBody(),
      ),
    );
  }
}
