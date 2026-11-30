import 'package:evently_app/features/onboarding/presentation/widgets/lets_start_page_view_body.dart';
import 'package:flutter/material.dart';

class LetsStartPageView extends StatelessWidget {
  const LetsStartPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SafeArea(child: LetsStartPageViewBody()));
  }
}
