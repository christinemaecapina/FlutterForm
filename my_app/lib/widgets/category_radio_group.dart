import 'package:flutter/material.dart';

class CategoryRadioGroup extends StatelessWidget {
  final String selectedCategory;
  final ValueChanged<String> onChanged;

  const CategoryRadioGroup({
    super.key,
    required this.selectedCategory,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final categories = ['Electronics', 'Furniture', 'Clothing'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Select Category',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        ...categories.map<Widget>((category) {
          return RadioListTile<String>(
            title: Text(category),
            value: category,
            groupValue: selectedCategory,
            onChanged: (value) => onChanged(value!),
          );
        }).toList(),
      ],
    );
  }
}
