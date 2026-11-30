import 'package:evently_app/features/auth/signup/presentation/widgets/signup_page_view_body.dart';
import 'package:flutter/material.dart';

class SignupPageView extends StatelessWidget {
  const SignupPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SafeArea(child: SignupPageViewBody()));
  }
}
