import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app/core/assets/app_assets.dart';
import 'package:store_app/core/routes/app_route_path.dart';
import 'package:store_app/core/styles/app_colors.dart';
import 'package:store_app/core/widgets/custom_text.dart';
import 'package:store_app/core/widgets/spacer.dart';
import 'package:store_app/features/auth/cubit/login_cubit.dart';
import 'package:store_app/features/auth/cubit/login_states.dart';
import 'package:store_app/features/auth/widgets/custom_login_button.dart';
import 'package:store_app/features/auth/widgets/custom_text_form_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool isPassword = true;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<LoginCubit>(
      create: (context) => LoginCubit(),
      
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset(AppAssets.loginHead, width: double.infinity),
              heightSpacer(20),
              CustomText(
                title: "Welcome Back!",
                style: AppTextStyle.textPrimary30Bold,
              ),
              CustomText(
                title: "Login to your account",
                style: AppTextStyle.textBlack16W500,
              ),
              heightSpacer(20),
              Image.asset(AppAssets.loginLogo, height: 200),
              heightSpacer(20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Form(
                  key: formKey,
                  child: BlocConsumer<LoginCubit, LoginState>(
                    listener: (context, state) {
                      if (state is LoginErrorState) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(state.errorMsg),
                            backgroundColor: Colors.red,
                          ),
                        );
                      } else if (state is LoginSuccessState) {
                        Navigator.pushReplacementNamed(
                            context, AppRoutePath.homeScreen);
                      }
                    },
                    builder: (context, state) {
                      return state is LoginLoadingState
                          ? Center(
                              child: CircularProgressIndicator(
                                color: AppColors.kPrimaryColor,
                              ),
                            )
                          : Column(
                              children: [
                                CustomTextFormField(
                                  controller: emailController,
                                  title: "Email",
                                ),
                                heightSpacer(20),
                                CustomTextFormField(
                                  controller: passwordController,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return "The password is required";
                                    } else if (value.length < 8) {
                                      return "Password must be at least 8 characters";
                                    }
                                    return null;
                                  },
                                  title: "Password",
                                  isPassword: isPassword,
                                  suffixIcon: isPassword
                                      ? Icons.visibility_off_outlined
                                      : Icons.visibility_outlined,
                                  onTapSuffixIcon: () {
                                    setState(() {
                                      isPassword = !isPassword;
                                    });
                                  },
                                ),
                                heightSpacer(10),
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: CustomText(
                                    title: "Forgot Password?",
                                    style:
                                        AppTextStyle.textPrimaryUnderline12W500,
                                  ),
                                ),
                                heightSpacer(35),
                                CustomLoginButton(
                                  buttonTitle: "Login",
                                  onTap: () {
                                    if (formKey.currentState!.validate()) {
                                      context.read<LoginCubit>().login(
                                            username: emailController.text,
                                            password: passwordController.text,
                                          );
                                    }
                                  },
                                ),
                                heightSpacer(35),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    CustomText(
                                      title: "Don't have an account?",
                                      style: AppTextStyle.textBlack16W500,
                                    ),
                                    CustomText(
                                      title: " Sign up",
                                      style: AppTextStyle.textPrimary16W500,
                                    ),
                                  ],
                                ),
                              ],
                            );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
