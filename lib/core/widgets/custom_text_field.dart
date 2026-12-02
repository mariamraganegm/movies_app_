import 'package:flutter/material.dart';
import '../utils/resources/app_colors.dart';

class CustomTextField extends StatefulWidget {
  final String hintText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final TextEditingController controller;
  final bool isPassword;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;

  const CustomTextField({
    super.key,
    required this.hintText,
    required this.controller,
    this.prefixIcon,
    this.suffixIcon,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.validator,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _obscureText = true;//علشان اخفي الباسورد

  @override
  Widget build(BuildContext context) {
    const double fieldRadius = 15.0;
    const Color fieldFillColor = Color(0xFF282A28);

    return SizedBox(
      height: 56,
      child: TextFormField(
        controller: widget.controller,
        obscureText: widget.isPassword ? _obscureText : false,
        keyboardType: widget.keyboardType,
        validator: widget.validator,
        style:  TextStyle(
          color: AppColor.whiteColor,
          fontFamily: 'Roboto',//الفوند بتاع الكلام
          fontWeight: FontWeight.w400,
          fontSize: 16,
        ),
        decoration: InputDecoration(
          filled: true,
          fillColor: fieldFillColor,
          hintText: widget.hintText,
          hintStyle:  TextStyle(
            color: AppColor.whiteColor,
            fontFamily: 'Roboto',
            fontWeight: FontWeight.w400,
            fontSize: 16,
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
          prefixIcon: widget.prefixIcon != null
              ? Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: widget.prefixIcon,
          )
              : null,
          prefixIconConstraints: const BoxConstraints(minWidth: 24, minHeight: 24),
          suffixIcon: widget.isPassword
              ? IconButton(
            icon: Icon(
              _obscureText ? Icons.visibility_off : Icons.visibility,
              color: AppColor.whiteColor,
              size: 22,
            ),
            onPressed: () => setState(() => _obscureText = !_obscureText),
          )
              : widget.suffixIcon,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(fieldRadius),
            borderSide: const BorderSide(color: fieldFillColor, width: 1),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(fieldRadius),
            borderSide: const BorderSide(color: fieldFillColor, width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(fieldRadius),
            borderSide:  BorderSide(color: AppColor.yellowColor, width: 1),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(fieldRadius),
            borderSide:  BorderSide(color: AppColor.redColor, width: 1),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(fieldRadius),
            borderSide: BorderSide(color: AppColor.redColor, width: 1),
          ),
        ),
      ),
    );
  }
}