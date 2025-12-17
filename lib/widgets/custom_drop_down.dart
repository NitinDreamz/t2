import 'package:flutter/material.dart';

import '../constants/constants.dart';
import '../util/ui_helper.dart';

typedef LabelBuilder<T> = String Function(T item);

class CustomDropdown<T> extends StatelessWidget {
  final List<DropdownMenuItem<T>> items;
  final T? value;
  final ValueChanged<T?> onChanged;
  final String label;
  final FormFieldValidator<T>? validator;
  final bool showBorder;
  final Color? fillColor;
  final Color borderColor;
  final Widget hint;
  final Color? enabledIconColor;
  final Color? dropDownColor;
  final Widget? icon;
  final double borderRadius;

  const CustomDropdown({
    super.key,
    required this.items,
    required this.onChanged,
    required this.hint,
    required this.value,
    this.label = '',
    this.validator,
    this.showBorder = true,
    this.fillColor = textFiledBackgroundColor,
    this.borderRadius = 8,
    this.enabledIconColor = primaryTextBlackColor,
    this.borderColor = primaryTextBlackColor,
    this.dropDownColor = textFiledBackgroundColor,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final scaledFontSize = UiHelper().getResponsiveFontSize(
      context,
      baseFontSize: 16,
    );
    return DropdownButtonFormField<T>(
      initialValue: value,
      dropdownColor: dropDownColor,
      decoration: InputDecoration(
        filled: true,
        contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        focusedBorder:
        showBorder
            ? OutlineInputBorder(
          borderSide: BorderSide(color: borderColor),
          borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
        )
            : null,
        disabledBorder:
        showBorder
            ? OutlineInputBorder(
          borderSide: BorderSide(color: borderColor),
          borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
        )
            : null,
        errorBorder:
        showBorder
            ? OutlineInputBorder(
          borderSide: BorderSide(color: borderColor),
          borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
        )
            : null,
        enabledBorder:
        showBorder
            ? OutlineInputBorder(
          borderSide: BorderSide(color: borderColor),
          borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
        )
            : null,
        border:
        showBorder
            ? OutlineInputBorder(
          borderSide: BorderSide(color: borderColor),
          borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
        )
            : OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
        ),
        fillColor: fillColor,
        labelText: label.isNotEmpty ? label : null,
        focusedErrorBorder:
        showBorder
            ? OutlineInputBorder(
          borderSide: BorderSide(color: borderColor),
          borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
        )
            : null,
      ),
      hint: hint,
      items: items,
      onChanged: onChanged,
      validator: validator,
      iconEnabledColor: enabledIconColor,
      icon: icon,
      style: TextStyle(fontFamily: poppinsFont, fontSize: scaledFontSize),
    );
  }
}
