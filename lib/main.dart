import 'package:evently_app/providers/app_config_provider.dart';
import 'package:evently_app/providers/app_localization_provider.dart';
import 'package:evently_app/providers/app_provider.dart';
import 'package:evently_app/features/addEvent/presentation/pages/add_event_page_view.dart';
import 'package:evently_app/features/editEvent/presentation/pages/edit_event_page_view.dart';
import 'package:evently_app/features/auth/login/presentation/pages/login_page_view.dart';
import 'package:evently_app/features/auth/reset/presentation/pages/reset_page_view.dart';
import 'package:evently_app/features/auth/signup/presentation/pages/signup_page_view.dart';
import 'package:evently_app/features/favorite/presentation/pages/favorite_page_view.dart';
import 'package:evently_app/features/home/presentation/pages/home_details_page_view.dart';
import 'package:evently_app/features/home/presentation/pages/home_page_view.dart';
import 'package:evently_app/features/onboarding/presentation/pages/lets_start_page_view.dart';
import 'package:evently_app/features/onboarding/presentation/pages/onboarding_page_view.dart';
import 'package:evently_app/features/profile/presentation/pages/profile_page_view.dart';
import 'package:evently_app/features/splash/presentation/pages/splash_page_view.dart';
import 'package:evently_app/firebase_options.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/root.dart';
import 'package:evently_app/theme/theme.dart';
import 'package:evently_app/utils/app_colors.dart';
import 'package:evently_app/utils/app_routes.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(EventlyApp());
}

class EventlyApp extends StatelessWidget {
  const EventlyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AppThemeProvider>(
          create: (context) => AppThemeProvider(),
        ),
        ChangeNotifierProvider<AppLocalizationProvider>(
          create: (context) => AppLocalizationProvider(),
        ),
        ChangeNotifierProvider(create: (context) => AppProvider()),
      ],
      child: Consumer2<AppThemeProvider, AppLocalizationProvider>(
        builder: (context, themeProvider, localizationProvider, child) =>
            MaterialApp(
              title: 'EventlyApp',
              debugShowCheckedModeBanner: false,
              localizationsDelegates: [
                AppLocalizations.delegate,
                ...GlobalMaterialLocalizations.delegates,
              ],
              supportedLocales: AppLocalizations.supportedLocales,
              locale: Locale(localizationProvider.defultAppLaguage),
              themeMode: themeProvider.themeMode,
              theme: Apptheme(appColorsGemini: LightColorsGemini()).themeData,
              darkTheme: Apptheme(appColorsGemini: DarkColorsGemini())
                  .themeData,
              routes: {
                AppRoutes.root: (context) => Root(),
                AppRoutes.splash: (context) => SplashPageView(),
                AppRoutes.letsStart: (context) => LetsStartPageView(),
                AppRoutes.onboarding: (context) => OnboardingPageView(),
                AppRoutes.login: (context) => LoginPageView(),
                AppRoutes.signup: (context) => SignupPageView(),
                AppRoutes.reset: (context) => ResetPageView(),
                AppRoutes.home: (context) => HomePageView(),
                AppRoutes.homeDetails: (context) => HomeDetailsPageView(),
                AppRoutes.favorite: (context) => FavoritePageView(),
                AppRoutes.profile: (context) => ProfilePageView(),
                AppRoutes.addEvent: (context) => AddEventPageView(),
                AppRoutes.editEvent: (context) => EditEventPageView(),
              },
              initialRoute: AppRoutes.splash,
            ),
      ),
    );
  }
}
