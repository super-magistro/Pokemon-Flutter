import 'package:flutter/material.dart';

class DropdownClearButton extends StatelessWidget {
  final VoidCallback onClear;
  const DropdownClearButton({super.key, required this.onClear});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.clear),
      onPressed: onClear,
    );
  }
}
