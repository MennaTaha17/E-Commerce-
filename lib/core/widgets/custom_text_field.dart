import 'package:flutter/material.dart';

import '../app_colors.dart';


class CustomTextField extends StatelessWidget {
  const CustomTextField({
    required this.text,
    required this.title,
    required this.controller,
    required this.validator,
    this.onSuffixIconTap,
    this.obscureText = false,
    this.iconPassword,
    super.key,
  });
  final String text;
  final String title;
  final IconData? iconPassword;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final obscureText;
  final VoidCallback? onSuffixIconTap;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: AppColors.white,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 10),
          TextFormField(
            controller: controller,
            validator: validator,
            obscureText: obscureText,
            cursorColor: AppColors.blue,
            decoration: InputDecoration(
              filled: true,
              fillColor: AppColors.white,
              hintText: text,
              hintStyle: TextStyle(
                color: Colors.grey,
                fontSize: 18,
                fontWeight: FontWeight.w300,
              ),
              suffixIcon:
                  iconPassword != null
                      ? IconButton(onPressed: onSuffixIconTap,
                      icon:Icon( iconPassword, color: Colors.grey))
                      : null,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide(color: AppColors.blue),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
