import 'package:flutter/material.dart';
import '../atoms/dropdown_clear_button.dart';

class TypeFilterRow extends StatelessWidget {
  final List<String> types;
  final String? selectedType;
  final ValueChanged<String?> onTypeChanged;
  final VoidCallback onClear;

  const TypeFilterRow({
    super.key,
    required this.types,
    required this.selectedType,
    required this.onTypeChanged,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Row(
        children: [
          Expanded(
            child: DropdownButton<String>(
              hint: const Text('Filtrer par type'),
              value: selectedType,
              isExpanded: true,
              items: types
                  .map((type) => DropdownMenuItem(
                value: type,
                child: Text(type[0].toUpperCase() + type.substring(1)),
              ))
                  .toList(),
              onChanged: onTypeChanged,
            ),
          ),
          DropdownClearButton(onClear: onClear),
        ],
      ),
    );
  }
}