import 'package:flutter/material.dart';

class DropdownCardCustom extends StatelessWidget {
  final String? selectedValue;
  final List<String> items;
  final String hintText;
  final void Function(String?) onChanged;
  final IconData? iconData;

  const DropdownCardCustom({
    super.key,
    required this.selectedValue,
    required this.items,
    required this.onChanged,
    required this.hintText,
    this.iconData,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.black.withOpacity(0.15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 8,
          horizontal: 16,
        ),
        child: DropdownButton<String>(
          isExpanded: true,
          value: selectedValue,
          hint: Text(
            hintText,
            style: const TextStyle(
              color: Colors.white,
            ),
          ),
          icon: const Icon(
            Icons.arrow_circle_down_rounded,
            color: Colors.white,
          ),
          underline: Container(),
          borderRadius: BorderRadius.circular(24),
          dropdownColor: Colors.black.withOpacity(0.9),
          style: const TextStyle(
            color: Colors.white,
          ),
          items: items.map((item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(
                item,
                style: const TextStyle(
                  color: Colors.white,
                ),
              ),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
