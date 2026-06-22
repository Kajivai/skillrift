import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextformfield extends StatelessWidget {
  CustomTextformfield({
    super.key,
    required this.controller,
    required this.labelText,
    required this.onChanged,
    this.prefixIcon,
    this.suffixIcon,
    required this.validator,
    this.obscureText,
    this.inputFormatters,
    this.keyboardType,
    this.expands,
    this.maxLength,
    this.maxLines,
    this.textAlignVertical,
    this.alignLabelWithHint,
    this.enabled,
  });
  TextEditingController? controller;
  String? labelText;
  Widget? prefixIcon, suffixIcon;
  String? Function(String?)? validator;
  void Function(String)? onChanged;
  bool? obscureText, expands, alignLabelWithHint, enabled;
  List<TextInputFormatter>? inputFormatters;
  TextInputType? keyboardType;
  int? maxLines, maxLength;
  TextAlignVertical? textAlignVertical;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      enabled: enabled ?? true,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      obscureText: obscureText ?? false,
      decoration: InputDecoration(
        labelText: labelText,
        alignLabelWithHint: alignLabelWithHint ?? false,
        labelStyle: TextStyle(color: Colors.grey, fontWeight: .w600),
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: const Color.fromARGB(122, 158, 158, 158),
            width: 0.8,
          ),
        ),
      ),
      validator: validator,
      onChanged: onChanged,
      expands: expands ?? false,
      maxLines: maxLines,
      maxLength: maxLength,
      textAlignVertical: textAlignVertical,
    );
  }
}
