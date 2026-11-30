import 'package:evently_app/features/favorite/presentation/widgets/favorite_page_view_body.dart';
import 'package:flutter/material.dart';

class FavoritePageView extends StatelessWidget {
  const FavoritePageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: FavoritePageViewBody()));
  }
}