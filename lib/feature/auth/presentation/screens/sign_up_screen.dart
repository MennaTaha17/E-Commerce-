import 'package:e_commerce/core/dependency_inj/dep_inj.dart';
import 'package:e_commerce/feature/auth/presentation/auth_cubit/sign_up_cubit.dart';
import 'package:e_commerce/feature/auth/presentation/auth_cubit/sign_up_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/app_colors.dart';
import '../../../../core/widgets/custom_elevated_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../gen/assets.gen.dart';

class SignUpScreen extends StatefulWidget {
  static const String routeName = "signUpScreen";
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formkey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _mobileNumberController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isObscure = true;
  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _mobileNumberController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<SignUpCubit>(),
      child: SafeArea(
        child: Scaffold(
          backgroundColor: AppColors.blue,
          body: SingleChildScrollView(
            child: Form(
              key: _formkey,
              child: Column(
                children: [
                  Assets.images.pngIm.routeLo.image(),
                  CustomTextField(
                    text: "enter your full name",
                    title: "Full Name",
                    controller: _nameController,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Please Enter your name";
                      }
                      return null;
                    },
                  ),
                  CustomTextField(
                    text: "enter your mobile no.",
                    title: "Mobile Number",
                    controller: _mobileNumberController,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Please Enter your mobile number";
                      }
                      return null;
                    },
                  ),
                  CustomTextField(
                    text: "enter your email address",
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
                    iconPassword:
                        _isObscure
                            ? Icons.visibility_off_outlined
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
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: BlocConsumer<SignUpCubit, SignUpState>(
                      listener: (context, state) {
                        if (state is SuccessState) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("Account created Successfully"),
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
                      builder: (context, state) {
                        final isLoading = state is LoadingState;
                        return CustomElevatedButton(
                          textButton: isLoading ? "Loading..." : "Signup",
                          onpressed:
                              isLoading
                                  ? null
                                  : () {
                                    if (_formkey.currentState!.validate()) {
                                      context.read<SignUpCubit>().signup(
                                        name: _nameController.text.trim(),
                                        mobileNumber:
                                            _mobileNumberController.text.trim(),
                                        email: _emailController.text.trim(),
                                        password:
                                            _passwordController.text.trim(),
                                      );
                                    }
                                  },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
