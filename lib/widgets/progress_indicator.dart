import 'package:flutter/material.dart';
import '../constants/constants.dart';

Widget customProgressIndicator({
  required bool visible,
  Color color = primaryButtonColor,
}) {
  return Visibility(
    visible: visible,
    child: SizedBox(
      width: 20,
      height: 20,
      child: CircularProgressIndicator(strokeWidth: 2, color: color),
    ),
  );
}
