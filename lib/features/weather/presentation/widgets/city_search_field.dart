import 'package:flutter/material.dart';

class CitySearchField extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSearch;

  const CitySearchField({
    super.key,
    required this.controller,
    required this.onSearch,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: 'Enter city',
        border: const OutlineInputBorder(),
        suffixIcon: IconButton(
          onPressed: onSearch,
          icon: const Icon(Icons.search),
        ),
      ),
      onSubmitted: (_) => onSearch(),
    );
  }
}
