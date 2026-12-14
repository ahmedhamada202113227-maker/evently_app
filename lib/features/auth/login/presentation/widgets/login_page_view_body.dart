import 'package:evently_app/core/services/firebase_auth_service.dart';
import 'package:evently_app/extensions/app_build_context_extension.dart';
import 'package:evently_app/shared/custom_text_button.dart';
import 'package:evently_app/shared/custom_text_field.dart';
import 'package:evently_app/shared/snack_bar_widget.dart';
import 'package:evently_app/utils/app_assets.dart';
import 'package:evently_app/utils/app_routes.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class LoginPageViewBody extends StatefulWidget {
  const LoginPageViewBody({super.key});

  @override
  State<LoginPageViewBody> createState() => _LoginPageViewBodyState();
}

class _LoginPageViewBodyState extends State<LoginPageViewBody> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController emailCtrl = TextEditingController(
    text: 'ahmed@gmail.com',
  );
  final TextEditingController passwordCtrl = TextEditingController(
    text: '1234567',
  );
  bool isLoading = false;
  bool isGoogleLoading = false;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: context.appLocalizationProvider.defultAppLaguage == 'en'
          ? .ltr
          : .rtl,
      child: Form(
        key: formKey,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: .stretch,
              children: [
                Gap(10),
                ImageIcon(AssetImage(Assets.assetsImagesOnboardingEvently)),
                Gap(45),
                // ------------------------------------
                // ------------- // Login Header Title
                // ------------------------------------
                Text(
                  context.appLocalizations!.login_to_account,
                  style: Theme.of(context).textTheme.titleLarge!
                      .copyWith(color: context.colorScheme.primary),
                ),
                Gap(25),
                // ------------------------------------
                // ------------- // Add Email to Login
                // ------------------------------------
                CustomTextField(
                  hintTxt: context.appLocalizations!.enter_email,
                  controller: emailCtrl,

                  preFixIcon: ImageIcon(
                    AssetImage(Assets.assetsImagesAuthIconsEmail),
                  ),
                  validator: (val) {
                    if (val == null || val.trim().isEmpty) {
                      return context.appLocalizations!.please_enter_the_email;
                    }
                    final bool emailValidate = RegExp(
                      r"^[a-zA-Z0-9.!#$%&’*+/=?^_`{|}~-]+@[a-zA-Z0-9-]+\.[a-zA-Z]{2,}$",
                    ).hasMatch(val);
                    if (!emailValidate) {
                      return 'Please enter the valid email';
                    }
                    return null;
                  },
                ),
                Gap(15),
                // ------------------------------------
                // ------------- // Add Password to Login
                // ------------------------------------
                CustomTextField(
                  hintTxt: context.appLocalizations!.enter_password,
                  controller: passwordCtrl,
                  preFixIcon: ImageIcon(
                    AssetImage(Assets.assetsImagesAuthIconsLock),
                  ),
                  suFFixIcon: IconButton(
                    onPressed: () {},
                    icon: ImageIcon(
                      AssetImage(Assets.assetsImagesAuthIconsEyeSlash),
                    ),
                  ),
                  validator: (val) {
                    if (val == null || val.trim().isEmpty) {
                      return context
                          .appLocalizations!
                          .please_enter_the_password;
                    }
                    // final bool emailValidate = RegExp(
                    //   r"^[a-zA-Z0-9.!#$%&’*+/=?^_`{|}~-]+@[a-zA-Z0-9-]+\.[a-zA-Z]{2,}$",
                    // ).hasMatch(val);
                    // if (!emailValidate) {
                    //   return 'Please enter the valid password';
                    // }
                    if (val.length < 6) {
                      return 'The Password is very Weak Please enter the valid';
                    }
                    return null;
                  },
                ),

                Gap(15),
                // ------------------------------------
                // ------------- // ForgetPassword to Login
                // ------------------------------------
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, AppRoutes.reset);
                  },
                  child: Directionality(
                    textDirection:
                        context.appLocalizationProvider.defultAppLaguage == 'en'
                        ? .rtl
                        : .ltr,
                    child: Text(
                      context.appLocalizations!.forget_password_question,
                      style: context.textTheme.headlineMedium!.copyWith(
                        color: context.colorScheme.primary,
                        decoration: .underline,
                        decorationColor: context.colorScheme.primary,
                        decorationThickness: 1.5,
                      ),
                    ),
                  ),
                ),
                Gap(45),
                // ------------------------------------
                // ------------- // Login Button
                // ------------------------------------
                CustomButton(
                  widget: isLoading
                      ? CircularProgressIndicator(
                          strokeWidth: 10,
                          color: context.colorScheme.scrim,
                        )
                      : Text(context.appLocalizations!.login),
                  onPressed: login,
                ),
                Gap(50),
                // ------------------------------------
                // ------------- // Don't Have Account to Login
                // ------------------------------------
                Row(
                  mainAxisAlignment: .center,
                  spacing: 6,
                  children: [
                    Text(
                      context.appLocalizations!.dont_have_account,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, AppRoutes.signup);
                      },
                      child: Text(
                        context.appLocalizations!.signup,
                        style: context.textTheme.headlineMedium!.copyWith(
                          color: context.colorScheme.primary,
                          decoration: .underline,
                          decorationColor: context.colorScheme.primary,
                          decorationThickness: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
                Gap(25),
                Row(
                  children: [
                    Expanded(child: Divider()),
                    Text(
                      context.appLocalizations!.or,
                      style: context.textTheme.displayMedium!.copyWith(
                        color: context.colorScheme.primary,
                      ),
                    ),
                    Expanded(child: Divider()),
                  ],
                ),
                Gap(25),
                // ------------------------------------
                // ------------- // Login With Google
                // ------------------------------------
                OutlinedButton(
                  onPressed: isGoogleLoading ? null : loginWithGoogle,
                  child: isGoogleLoading
                      ? SizedBox(
                          height: 24,
                          width: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            color: context.colorScheme.primary,
                          ),
                        )
                      : Directionality(
                          textDirection:
                              context.appLocalizationProvider.defultAppLaguage ==
                                  'en'
                              ? .ltr
                              : .ltr,
                          child: Row(
                            mainAxisAlignment: .center,
                            spacing: 10,
                            children: [
                              ImageIcon(
                                AssetImage(Assets.assetsImagesAuthIconsGoogle),
                              ),
                              Text(
                                context.appLocalizations!.login_with_google,
                                style: context.textTheme.displayLarge!.copyWith(
                                  color: context.colorScheme.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ------------------------------------
  // ---------- // login function to enter
  // ------------------------------------
  void login() async {
    if (formKey.currentState!.validate()) {
      setState(() {
        isLoading = true;
      });
      // ------------------------------------
      // ---------- // try
      // ------------------------------------
      try {
        User? _ = await FirebaseAuthService.loginToYourAccount(
          email: emailCtrl.text,
          password: passwordCtrl.text,
        );
        setState(() {
          isLoading = false;
        });

        Navigator.pushNamed(
          // ignore: use_build_context_synchronously
          context,
          AppRoutes.letsStart,
        );
        SnackBarWidget.show(
          // ignore: use_build_context_synchronously
          context: context,
          animatedSnackBarType: .success,
          massage: 'welcome back ❤',
        );
        // ignore: use_build_context_synchronously
        // ------------------------------------
        // ---------- // firebase check
        // ------------------------------------
      } on FirebaseAuthException catch (e) {
        if (e.code == 'user-not-found') {
          SnackBarWidget.show(
            // ignore: use_build_context_synchronously
            context: context,
            animatedSnackBarType: .success,
            massage: 'No user found for that email.',
          );
        } else if (e.code == 'wrong-password') {
          SnackBarWidget.show(
            // ignore: use_build_context_synchronously
            context: context,
            animatedSnackBarType: .success,
            massage: 'Wrong password provided for that user.',
          );
        }
        setState(() {
          isLoading = false;
        });
        SnackBarWidget.show(
          // ignore: use_build_context_synchronously
          context: context,
          animatedSnackBarType: .error,
          massage: e.toString(),
        );
        // ------------------------------------
        // ---------- // catch
        // ------------------------------------
      } catch (e) {
        setState(() {
          isLoading = false;
        });
        SnackBarWidget.show(
          // ignore: use_build_context_synchronously
          context: context,
          animatedSnackBarType: .error,
          massage: e.toString(),
        );
      } finally {
        setState(() {
          isLoading = false;
        });
      }
    } else {
      return null;
    }
  }

  Future<void> loginWithGoogle() async {
    if (isLoading || isGoogleLoading) return;
    setState(() {
      isGoogleLoading = true;
    });
    try {
      final User? user = await FirebaseAuthService.loginWithGoogle();
      if (!mounted) return;
      if (user == null) return;

      Navigator.pushReplacementNamed(context, AppRoutes.letsStart);
      SnackBarWidget.show(
        context: context,
        animatedSnackBarType: .success,
        massage: 'welcome back ❤',
      );
    } catch (e) {
      if (!mounted) return;
      SnackBarWidget.show(
        context: context,
        animatedSnackBarType: .error,
        massage: e.toString(),
      );
    } finally {
      if (mounted) {
        setState(() {
          isGoogleLoading = false;
        });
      }
    }
  }
}
