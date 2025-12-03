import 'package:flutter/material.dart';

class TextformfieldCustom extends StatelessWidget {
  final TextEditingController controller;
  IconData iconData;
  final String hintText;
  final int maxLines;

  TextformfieldCustom({
    super.key,
    required this.controller,
    required this.iconData,
    required this.hintText,
    this.maxLines = 1,
    });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      style: TextStyle(
        color: Colors.white
      ),
      decoration: InputDecoration(
        prefixIcon: Icon(iconData),
        prefixIconColor: Colors.white,
        filled: true,
        fillColor: Colors.black.withOpacity(0.35),
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.white),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Debe ingresar un dato";
        }
        return null;
      },
    );
  }
}