import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:urolog/app/constants/text_font_style.dart';
import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/features/auth/presentation/login/view_model/login_view_model.dart';
import 'package:urolog/gen/assets.gen.dart';
import 'package:urolog/gen/colors.gen.dart';
import 'package:urolog/shared/common_widgets/custom_form_field.dart';
import 'package:urolog/utils/ui_helpers.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  // final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _studentIdController = TextEditingController();

  String? _validatePhone(String? value) {
    if (value == null || value.isEmpty) return 'Student ID is required';
    final phoneRegex = RegExp(r'^\d{10}$');
    if (!phoneRegex.hasMatch(value)) {
      return 'Enter a valid 10-digit phone number';
    }
    return null;
  }

  String? _validateText(String? value) {
    if (value == null || value.isEmpty) return 'Student ID is required';
    final textLimitRegExp = RegExp('^.{0,13}\$');
    if (!textLimitRegExp.hasMatch(value)) {
      return 'Text must be between 0 and 13 characters';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Password is required';
    return null;
  }

  @override
  void dispose() {
    _studentIdController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(24.sp),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Image/logo at the top instead of 'Sign In' text
                  Image.asset(
                    Assets
                        .images
                        .urologLogo
                        .path, // <-- Replace with your actual image path
                    height: 50.sp,
                    fit: BoxFit.contain,
                  ),
                  UIHelper.verticalSpace(34.h),
                  _buildPhoneField(),
                  UIHelper.verticalSpace(22.h),
                  _buildPasswordField(),
                  UIHelper.verticalSpace(40.h),
                  _buildTestLoginButtons(), // <-- INSERTED HERE
                  UIHelper.verticalSpace(16.h),
                  _buildSignInButton(),
                  UIHelper.verticalSpaceSmall,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: 'By signing up, you agree to our ',
                              style: TextFontStyle
                                  .headline12w400cF1F1F1styleLexend
                                  .copyWith(
                                    color: AppColors.c737373,
                                    fontSize: 10.sp,
                                  ),
                            ),
                            TextSpan(
                              text: 'Privacy Policy',
                              style: TextFontStyle
                                  .headline12w400cF1F1F1styleLexend
                                  .copyWith(
                                    color: AppColors.c2A3A8F,
                                    fontSize: 10.sp,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  UIHelper.verticalSpace(30.h),
                  UIHelper.verticalSpaceSmall,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () => nav.toSignup(),
                        child: Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: "Don't have an account? ",
                                style: TextFontStyle
                                    .headline12w400cF1F1F1styleLexend
                                    .copyWith(
                                      color: AppColors.c737373,
                                      fontSize: 12.sp,
                                    ),
                              ),
                              TextSpan(
                                text: 'Sign Up',
                                style: TextFontStyle
                                    .headline12w400cF1F1F1styleLexend
                                    .copyWith(
                                      color: AppColors.c2A3A8F,
                                      fontSize: 12.sp,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPhoneField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Student ID',
          style: TextFontStyle.headline12w400cF1F1F1styleLexend.copyWith(
            color: AppColors.primaryColor,
          ),
        ),
        UIHelper.verticalSpace(8.h),
        CustomFormField(
          borderRadius: 3.sp,
          borderCOlor: AppColors.textInputBorder,
          fillColor: AppColors.textInputFill,
          textInputAction: TextInputAction.next,
          controller: _studentIdController,
          validator: _validateText,
        ),
      ],
    );
  }

  Widget _buildPasswordField() {
    return Consumer<LoginViewModel>(
      builder: (context, vm, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Password',
              style: TextFontStyle.headline12w400cF1F1F1styleLexend.copyWith(
                color: AppColors.primaryColor,
              ),
            ),
            UIHelper.verticalSpace(8.h),
            CustomFormField(
              isPass: true,
              borderCOlor: AppColors.textInputBorder,
              fillColor: AppColors.textInputFill,
              borderRadius: 3.sp,
              isObsecure: vm.isObscure,
              suffixIcon: GestureDetector(
                onTap: () => vm.toggleObscure(),
                child: Icon(
                  vm.isObscure ? Icons.visibility : Icons.visibility_off,
                  size: 21.sp,
                ),
              ),
              textInputAction: TextInputAction.done,
              controller: _passwordController,
              validator: _validatePassword,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () => vm.toggleRememberMe(),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Checkbox(
                        activeColor: AppColors.c2A3A8F,
                        value: vm.isRememberMe,
                        onChanged: (value) {},
                      ),
                      Text(
                        'Remember me',
                        style: TextFontStyle.headline12w400cF1F1F1styleLexend
                            .copyWith(
                              color: AppColors.c737373,
                              fontSize: 10.sp,
                            ),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () => nav.toForgotPassEmail(),
                  child: Text(
                    'Forgot password?',
                    style: TextFontStyle.headline12w400cF1F1F1styleLexend
                        .copyWith(color: AppColors.c737373, fontSize: 10.sp),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _buildTestLoginButtons() {
    // You can style these as you like (Row, Column, etc.). Here, one per row.
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.cF7F8FB,
              foregroundColor: AppColors.primaryColor,
              side: BorderSide(color: AppColors.cACB7BD, width: 0.4),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () {
              _studentIdController.text = 'NIM837419';
              _passwordController.text = '12345678';
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.play_arrow),
                SizedBox(width: 8),
                Text(
                  'Test PPDS',
                  style: TextFontStyle.headline12w600c0C89BFstyleLexend
                      .copyWith(color: AppColors.c2A3A8F),
                ),
                SizedBox(width: 16),
                Text(
                  '(NIM837419 / 12345678)',
                  style: TextFontStyle.headline12w400cF1F1F1styleLexend,
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.cF7F8FB,
              foregroundColor: AppColors.primaryColor,
              side: BorderSide(color: AppColors.cACB7BD, width: 0.4),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () {
              _studentIdController.text = 'andinugraha';
              _passwordController.text = '12345678';
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.play_arrow),
                SizedBox(width: 8),
                Text(
                  'Test Konsulen',
                  style: TextFontStyle.headline12w600c0C89BFstyleLexend
                      .copyWith(color: AppColors.c2A3A8F),
                ),
                SizedBox(width: 16),
                Text(
                  '(andinugraha / 12345678)',
                  style: TextFontStyle.headline12w400cF1F1F1styleLexend,
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.cF7F8FB,
              foregroundColor: AppColors.primaryColor,
              side: BorderSide(color: AppColors.cACB7BD, width: 0.4),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () {
              _studentIdController.text = 'taufit23';
              _passwordController.text = '12345678';
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.play_arrow),
                SizedBox(width: 8),
                Text(
                  'Admin',
                  style: TextFontStyle.headline12w600c0C89BFstyleLexend
                      .copyWith(color: AppColors.c2A3A8F),
                ),
                SizedBox(width: 16),
                Text(
                  '(taufit23 / 12345678)',
                  style: TextFontStyle.headline12w400cF1F1F1styleLexend,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSignInButton() {
    return Consumer<LoginViewModel>(
      builder: (context, vm, _) {
        return GestureDetector(
          onTap: () async {
            if (_formKey.currentState!.validate()) {
              final studentID = _studentIdController.text.trim();
              final password = _passwordController.text;

              bool success = await vm.signIn(
                studentID: studentID,
                password: password,
                context: context,
              );
              if (success) {
                vm.checklogin(true); // <-- Tell the provider you're logged in
                nav.toNavigation(index: 0); // <-- Go back to AccountScreen
              }
            }
          },
          child: Container(
            width: 135.sp,
            padding: EdgeInsets.all(15.sp),
            decoration: ShapeDecoration(
              color: AppColors.primaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(50),
              ),
            ),
            child: Center(
              child: Text(
                'Login',
                style: TextFontStyle.headline12w600c0C89BFstyleLexend.copyWith(
                  color: AppColors.cFFFFFF,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class AuthIconButton extends StatelessWidget {
  const AuthIconButton({super.key, required this.image, required this.label});

  final String image;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      // height: 44,
      padding: EdgeInsets.all(16.sp),
      decoration: ShapeDecoration(
        color: const Color(0xFFF7F8FB),
        shape: RoundedRectangleBorder(
          side: BorderSide(width: 0.40, color: const Color(0xFFACB7BD)),
          borderRadius: BorderRadius.circular(1),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(image, height: 24.h, width: 24.w),
          UIHelper.horizontalSpaceSmall,
          Text(
            label,
            style: TextFontStyle.headline12w400cF1F1F1styleLexend.copyWith(
              color: AppColors.cAFAFAF,
            ),
          ),
        ],
      ),
    );
  }
}
