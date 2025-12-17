import 'package:flutter/material.dart';

import '../constants/constants.dart';
import '../util/upper_case_formatter.dart';

class CustomTextField extends StatefulWidget {
  final String? hint;
  final String? labelText;
  final TextEditingController controller;
  final bool isPassword;
  final int maxLines;
  final int? maxCharacterLimit;
  final TextInputType keyboardType;
  final bool showBorder;
  final String? Function(String?)? validator;
  final bool isOnlyUpperCase;
  final Widget? prefixIcon;
  final Color? fillColor;
  final bool showCountryCode;
  final double bottomPadding;
  final double borderRadius;

  const CustomTextField({
    super.key,
    this.hint,
    required this.controller,
    required this.isPassword,
    required this.maxLines,
    required this.keyboardType,
    this.maxCharacterLimit,
    this.borderRadius = 8,
    this.showCountryCode = false,
    this.validator,
    this.labelText,
    this.showBorder = false,
    this.isOnlyUpperCase = false,
    this.prefixIcon,
    this.bottomPadding = 10,
    this.fillColor = Colors.white,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool _isObscured;

  @override
  void initState() {
    super.initState();
    _isObscured = widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: widget.bottomPadding),
      child: TextFormField(
        onTapOutside: (event) {
          FocusScope.of(context).unfocus();
        },
        maxLength: widget.maxCharacterLimit,
        inputFormatters:
            widget.isOnlyUpperCase ? [UpperCaseTextFormatter()] : [],
        textCapitalization:
            widget.isOnlyUpperCase
                ? TextCapitalization.characters
                : TextCapitalization.none,
        controller: widget.controller,
        obscureText: _isObscured,
        maxLines: widget.maxLines,
        style: TextStyle(
          color: primaryTextBlackColor,
          // fontFamily: interFont,
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
        keyboardType: widget.keyboardType,
        cursorColor: primaryTextBlackColor,
        decoration: InputDecoration(
          suffixIcon:
              widget.isPassword
                  ? IconButton(
                    icon: Icon(
                      // Change icon based on the state
                      _isObscured ? Icons.visibility_off : Icons.visibility,
                      color: primaryTextBlackColor.withValues(alpha: 0.7),
                    ),
                    onPressed: () {
                      // Update the state to toggle visibility
                      setState(() {
                        _isObscured = !_isObscured;
                      });
                    },
                  )
                  : null,
          prefixText: widget.showCountryCode ? '+91 ' : null,
          prefixStyle:
              widget.showCountryCode
                  ? TextStyle(
                    color: primaryTextBlackColor,
                    // Match your text color
                    fontFamily: poppinsFont,
                    fontSize: 16,
                    letterSpacing: 1,
                    fontWeight: FontWeight.w600,
                  )
                  : null,
          prefixIcon: widget.prefixIcon,
          errorMaxLines: 2,
          floatingLabelStyle: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 12,
            fontFamily: poppinsFont,
            color: primaryTextBlackColor,
            letterSpacing: 0,
          ),
          floatingLabelBehavior: FloatingLabelBehavior.never,
          focusedBorder:
              widget.showBorder
                  ? OutlineInputBorder(
                    borderSide: BorderSide(color: primaryBorderColor),
                    borderRadius: BorderRadius.all(
                      Radius.circular(widget.borderRadius),
                    ),
                  )
                  : null,
          fillColor: widget.fillColor,
          filled: true,
          isDense: true,
          labelText: widget.labelText,
          labelStyle: TextStyle(
            fontFamily: poppinsFont,
            fontSize: 14,
            color: primaryTextBlackColor,
            fontWeight: FontWeight.w400,
          ),
          hintStyle: TextStyle(
            fontFamily: poppinsFont,
            fontSize: 14,
            color: hintTextColor,
            fontWeight: FontWeight.w400,
          ),
          hintText: widget.hint,
          errorBorder:
              widget.showBorder
                  ? OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.red),
                    borderRadius: BorderRadius.all(
                      Radius.circular(widget.borderRadius),
                    ),
                  )
                  : null,
          border:
              widget.showBorder
                  ? OutlineInputBorder(
                    borderSide: BorderSide(color: primaryBorderColor),
                    borderRadius: BorderRadius.all(
                      Radius.circular(widget.borderRadius),
                    ),
                  )
                  : OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.all(
                      Radius.circular(widget.borderRadius),
                    ),
                  ),
          disabledBorder:
              widget.showBorder
                  ? OutlineInputBorder(
                    borderSide: BorderSide(color: primaryBorderColor),
                    borderRadius: BorderRadius.all(
                      Radius.circular(widget.borderRadius),
                    ),
                  )
                  : null,
          enabledBorder:
              widget.showBorder
                  ? OutlineInputBorder(
                    borderSide: BorderSide(color: primaryBorderColor),
                    borderRadius: BorderRadius.all(
                      Radius.circular(widget.borderRadius),
                    ),
                  )
                  : null,
        ),
        validator: widget.validator,
      ),
    );
  }
}
