import 'package:evently_app/providers/app_provider.dart';
import 'package:evently_app/extensions/app_build_context_extension.dart';
import 'package:evently_app/shared/custom_text_button.dart';
import 'package:evently_app/shared/custom_text_field.dart';
import 'package:evently_app/shared/snack_bar_widget.dart';
import 'package:evently_app/utils/app_assets.dart';
import 'package:evently_app/utils/app_routes.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';

import '../../../../../core/services/firebase_auth_service.dart';

class SignupPageViewBody extends StatefulWidget {
  const SignupPageViewBody({super.key});

  @override
  State<SignupPageViewBody> createState() => _SignupPageViewBodyState();
}

class _SignupPageViewBodyState extends State<SignupPageViewBody> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController nameCtrl = TextEditingController(text: 'ahmed');
  final TextEditingController emailCtrl = TextEditingController(
    text: 'ahmed@gmail.com',
  );
  final TextEditingController passwordCtrl = TextEditingController(
    text: '1234567',
  );
  final TextEditingController confirmPasswordCtrl = TextEditingController(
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
                // ------------- // Signup Header Title
                // ------------------------------------

                Text(
                  context.appLocalizations!.create_account,
                  style: Theme.of(context).textTheme.titleLarge!
                      .copyWith(color: context.colorScheme.primary),
                ),
                Gap(25),
                // ------------------------------------
                // ------------- // Add Username to Signup
                // ------------------------------------

                CustomTextField(
                  hintTxt: context.appLocalizations!.enter_name,
                  controller: nameCtrl,
                  preFixIcon: ImageIcon(
                    AssetImage(Assets.assetsImagesAuthIconsEmail),
                  ),
                  validator: (val) {
                    if (val == null || val.trim().isEmpty) {
                      return context.appLocalizations!.please_enter_the_name;
                    }
                    return null;
                  },
                ),

                Gap(25),
                // ------------------------------------
                // ------------- // Add Email to Signup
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
                    return null;
                  },
                ),
                Gap(15),
                // ------------------------------------
                // ------------- // Add Password to Signup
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
                    return null;
                  },
                ),
                Gap(25),
                // ------------------------------------
                // ------------- // Add Confirm Password to Signup
                // ------------------------------------

                CustomTextField(
                  hintTxt: context.appLocalizations!.confirm_password,
                  controller: confirmPasswordCtrl,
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
                          .please_enter_the_confirm_password;
                    }
                    if (val.trim() != passwordCtrl.text) {
                      return 'the password doesnt match';
                    }
                    return null;
                  },
                ),
                Gap(45),
                // ------------------------------------
                // ------------- // Signup Button
                // ------------------------------------

                CustomButton(
                  widget: isLoading == true
                      ? CircularProgressIndicator(
                          color: context.colorScheme.scrim,
                        )
                      : Text(context.appLocalizations!.signup),
                  onPressed: register,
                ),

                Gap(50),
                // ------------------------------------
                // ------------- // Already Have Account to Login
                // ------------------------------------

                Row(
                  mainAxisAlignment: .center,
                  spacing: 6,
                  children: [
                    Text(
                      context.appLocalizations!.already_have_account,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        context.appLocalizations!.login,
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
                // ------------- // Signup With Google
                // ------------------------------------

                OutlinedButton(
                  onPressed: isGoogleLoading ? null : signUpWithGoogle,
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
                                context.appLocalizations!.signup_with_google,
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
  // ---------- // register function to create new account
  // ------------------------------------

  void register() async {
    if (formKey.currentState!.validate()) {
      setState(() {
        isLoading = true;
      });
      try {
        // ---------- //
        User? newUser = await FirebaseAuthService.createNewAccount(
          email: emailCtrl.text,
          password: passwordCtrl.text,
          name: nameCtrl.text,
        );
        setState(() {
          isLoading = false;
        });

        FirebaseAuth.instance.currentUser?.displayName == newUser?.displayName;
        // ignore: use_build_context_synchronously
        Provider.of<AppProvider>(
          // ignore: use_build_context_synchronously
          context,
          listen: false,
        ).displayUserName(newUser?.displayName ?? '');
        Navigator.pushNamed(
          // ignore: use_build_context_synchronously
          context,
          AppRoutes.login,
        );
        SnackBarWidget.show(
          // ignore: use_build_context_synchronously
          context: context,
          animatedSnackBarType: .success,
          massage: 'successfully created a new account , you can login now',
        );
        // ignore: use_build_context_synchronously
        // ------------------------------------
        // ---------- // firebase check
        // ------------------------------------
      } on FirebaseAuthException catch (e) {
        if (e.code == 'weak-password') {
          SnackBarWidget.show(
            // ignore: use_build_context_synchronously
            context: context,
            animatedSnackBarType: .error,
            massage: 'The password provided is too weak.',
          );
        } else if (e.code == 'email-already-in-use') {
          SnackBarWidget.show(
            // ignore: use_build_context_synchronously
            context: context,
            animatedSnackBarType: .error,
            massage: 'The account already exists for that email.',
          );
        }
        // ------------------------------------
        // ---------- // catch
        // ------------------------------------
      } catch (e) {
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

  Future<void> signUpWithGoogle() async {
    if (isLoading || isGoogleLoading) return;
    setState(() {
      isGoogleLoading = true;
    });
    try {
      final User? user = await FirebaseAuthService.loginWithGoogle();
      if (!mounted) return;
      if (user == null) return;

      Provider.of<AppProvider>(
        context,
        listen: false,
      ).displayUserName(user.displayName ?? '');

      Navigator.pushReplacementNamed(context, AppRoutes.root);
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
