import 'package:evently_app/features/profile/presentation/widgets/profile_page_view_body.dart';
import 'package:flutter/material.dart';

class ProfilePageView extends StatelessWidget {
  const ProfilePageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SafeArea(child: ProfilePageViewBody()));
  }
}
