import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../core/services/auth_error_mapper.dart';
import '../../core/services/auth_service.dart';
import '../../core/utils/resources/app_assets.dart';
import '../../core/utils/resources/app_colors.dart';
import '../../core/utils/resources/app_routes.dart';
import '../../core/utils/validators.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/custom_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _authService = AuthService();

  bool _isLoading = false;
  bool _isGoogleLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _loginWithEmail() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    try {
      await _authService.signInWithEmail(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, AppRoutes.homeRouteName);
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(mapAuthError(e.code))),
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _loginWithGoogle() async {
    if (_isGoogleLoading) return;

    setState(() => _isGoogleLoading = true);
    try {
      final credential = await _authService.signInWithGoogle();
      if (credential == null || !mounted) return;
      Navigator.pushReplacementNamed(context, AppRoutes.homeRouteName);
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(mapAuthError(e.code))),
      );
    } catch (e, stackTrace) {
      debugPrint('Google sign-in error in LoginScreen: $e');
      debugPrint('StackTrace: $stackTrace');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Google sign-in failed: $e')),
      );
    } finally {
      if (mounted) {
        setState(() => _isGoogleLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;

    return Scaffold(
      backgroundColor: AppColor.blackColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.04,
            vertical: height * 0.025,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: height * 0.07),
                Center(
                  child: Image.asset(
                    AppAssets.logoSplash,
                    width: width * 0.45,
                    height: height * 0.2,
                    fit: BoxFit.contain,
                  ),
                ),
                SizedBox(height: height * 0.03),
                CustomTextField(
                  hintText: 'Email',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: AppValidators.validateEmail,
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(width * 0.02),
                    child: SvgPicture.asset(
                      AppAssets.emailIcon,
                      width: width * 0.05,
                      height: width * 0.05,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                SizedBox(height: height * 0.02),
                CustomTextField(
                  hintText: 'Password',
                  controller: _passwordController,
                  isPassword: true,
                  validator: AppValidators.validatePassword,
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(width * 0.02),
                    child: SvgPicture.asset(
                      AppAssets.passwordIcon,
                      width: width * 0.05,
                      height: width * 0.05,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                SizedBox(height: height * 0.015),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.forgetPasswordRouteName);
                    },
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: Text(
                      'Forgot Password ?',
                      style: TextStyle(
                        color: AppColor.yellowColor,
                        fontFamily: 'Roboto',
                        fontWeight: FontWeight.w400,
                        fontSize: width * 0.033,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: height * 0.025),
                CustomButton(
                  text: 'Login',
                  onPressed: _loginWithEmail,
                  isLoading: _isLoading,
                ),
                SizedBox(height: height * 0.02),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't Have Account ? ",
                      style: TextStyle(
                        color: AppColor.whiteColor,
                        fontFamily: 'Roboto',
                        fontWeight: FontWeight.w400,
                        fontSize: width * 0.033,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, AppRoutes.registerRouteName);
                      },
                      child: Text(
                        'Create One',
                        style: TextStyle(
                          color: AppColor.yellowColor,
                          fontFamily: 'Roboto',
                          fontWeight: FontWeight.w500,
                          fontSize: width * 0.033,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: height * 0.025),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: width * 0.22,
                      child: Divider(
                        color: AppColor.yellowColor,
                        thickness: 1.1,
                        height: 1.1,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: width * 0.025),
                      child: Text(
                        'OR',
                        style: TextStyle(
                          color: AppColor.yellowColor,
                          fontFamily: 'Roboto',
                          fontWeight: FontWeight.w400,
                          fontSize: width * 0.033,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: width * 0.22,
                      child: Divider(
                        color: AppColor.yellowColor,
                        thickness: 1.1,
                        height: 1.1,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: height * 0.025),
                CustomButton(
                  text: 'Login With Google',
                  onPressed: _loginWithGoogle,
                  isLoading: _isGoogleLoading,
                  icon: SvgPicture.asset(
                    AppAssets.googleIcon,
                    width: width * 0.055,
                    height: width * 0.055,
                    fit: BoxFit.contain,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}