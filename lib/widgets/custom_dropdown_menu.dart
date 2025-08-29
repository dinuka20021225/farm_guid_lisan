import 'package:farm_guide/constants/colors.dart';
import 'package:flutter/material.dart';

class CustomDropdownMenu extends StatelessWidget {
  final String hintText;
  final String? value;
  final ValueChanged<String?>? onChanged;
  final List<String>? items;

  const CustomDropdownMenu({
    super.key,
    required this.hintText,
    this.value,
    this.onChanged,
    this.items,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: value,
      onChanged: onChanged,
      style: const TextStyle(
        fontSize: 16.0,
        color: Colors.black,
      ),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(
          color: Colors.grey[600],
          fontSize: 18,
        ),
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.grey, width: 1),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.green, width: 2),
        ),
        errorBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.red, width: 1),
        ),
        focusedErrorBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.red, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
      ),
      items: const [
        DropdownMenuItem(
          value: 'Vegetables',
          child: Text('Vegetables'),
        ),
        DropdownMenuItem(
          value: 'Fruits',
          child: Text('Fruits'),
        ),
        DropdownMenuItem(
          value: 'Rice',
          child: Text('Rice'),
        ),
        DropdownMenuItem(
          value: 'Other',
          child: Text('Other'),
        ),
      ],
      icon: Icon(Icons.arrow_drop_down, color: AppColors.primaryColor),
      dropdownColor: Colors.white,
      borderRadius: BorderRadius.circular(8),
      isExpanded: true,
    );
  }
}
