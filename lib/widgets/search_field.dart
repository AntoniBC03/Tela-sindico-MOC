import 'package:flutter/material.dart';

class SearchField extends StatelessWidget {
  final String hint;
  final double width;
  const SearchField({super.key, required this.hint, this.width = 320});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: TextField(
        decoration: InputDecoration(
          hintText: hint,
          prefixIcon: const Icon(Icons.search),
        ),
      ),
    );
  }
}
