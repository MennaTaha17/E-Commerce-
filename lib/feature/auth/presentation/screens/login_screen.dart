import 'package:e_commerce/core/app_colors.dart';
import 'package:e_commerce/core/dependency_inj/dep_inj.dart';
import 'package:e_commerce/feature/auth/presentation/auth_cubit/login_cubit.dart';
import 'package:e_commerce/feature/auth/presentation/auth_cubit/login_state.dart';
import 'package:e_commerce/feature/auth/presentation/screens/sign_up_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import '../../../../core/widgets/custom_elevated_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../gen/assets.gen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  static const String routeName = "signIn_screen";

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isObscure = true;
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<LoginCubit>(),
      child: SafeArea(
        child: Scaffold(
          backgroundColor: AppColors.blue,
          body: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Assets.images.pngIm.routeLo.image(),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Container(
                          child: Column(
                            children: [
                              Text(
                                "Welcome Back To Route",
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                "Please sign in with your mail",
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomTextField(
                          text: "enter your email",
                          title: "E-mail address",
                          controller: _emailController,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return "Please Enter your email";
                            }
                            return null;
                          },
                        ),
                        CustomTextField(
                          text: "enter your password",
                          title: "Password",
                          obscureText: _isObscure,
                          iconPassword: _isObscure ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                          onSuffixIconTap: () {
                            setState(() {
                              _isObscure = !_isObscure;
                            });
                          },
                          controller: _passwordController,

                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return "Please Enter your Password";
                            }
                            return null;
                          },
                        ),
                        Align(
                          alignment: Alignment.bottomRight,
                          child: TextButton(
                            onPressed: () {},
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                              ),
                              child: Text(
                                "Forget Password",
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 18,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: BlocConsumer<LoginCubit, LoginState>(
                            builder: (context, state) {
                              final isLoading = state is LoadingState;
                              return CustomElevatedButton(
                                textButton: isLoading ? "Loading..." : "Login",
                                onpressed:
                                    isLoading
                                        ? null
                                        : () {
                                          if (_formKey.currentState!
                                              .validate()) {
                                            context.read<LoginCubit>().login(
                                              email:
                                                  _emailController.text.trim(),
                                              password:
                                                  _passwordController.text
                                                      .trim(),
                                            );
                                          }
                                        },
                              );
                            },
                            listener: (context, state) {
                              if (state is SuccessState) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text("Signed in Successfully"),
                                    backgroundColor: Colors.green,
                                  ),
                                );
                              } else if (state is ErrorState) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(state.errorMessage),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                              }
                            },
                          ),
                        ),
                        Align(
                          alignment: Alignment.center,
                          child: TextButton(
                            onPressed: () {
                              Navigator.of(
                                context,
                              ).pushNamed(SignUpScreen.routeName);
                            },
                            child: Text(
                              "Don’t have an account? Create Account",
                              style: TextStyle(
                                color: AppColors.white,
                                fontWeight: FontWeight.w500,
                                fontSize: 16,
                              ),
                            ),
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
}
