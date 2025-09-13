import 'package:flutter/material.dart';

class FiltersRow extends StatelessWidget {
  const FiltersRow({super.key});

  @override
  Widget build(BuildContext context) {
    return const _FiltersRowWidget();
  }
}

class _FiltersRowWidget extends StatelessWidget {
  const _FiltersRowWidget();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: const [
          FilterChipWidget(label: "Filters", icon: Icons.tune, selected: true),
          SizedBox(width: 20),
          FilterChipWidget(label: "Age", dropdown: true),
          SizedBox(width: 20),
          FilterChipWidget(label: "Height", dropdown: true),
          SizedBox(width: 20),
          FilterChipWidget(label: "Habits", dropdown: true),
        ],
      ),
    );
  }
}

class FilterChipWidget extends StatelessWidget {
  final String label;
  final bool selected;
  final bool dropdown;
  final IconData? icon;

  const FilterChipWidget({
    super.key,
    required this.label,
    this.selected = false,
    this.dropdown = false,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: selected ? const Color(0xFFF3E0F7) : const Color(0xFFF2F2F2),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: selected ? const Color(0xFF5E1053) : Colors.transparent,
        ),
      ),
      child: Row(
        children: [
          if (icon != null)
            Icon(
              icon,
              size: 16,
              color: selected ? const Color(0xFF5E1053) : Colors.black54,
            ),
          if (icon != null) const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: selected ? const Color(0xFF5E1053) : Colors.black87,
            ),
          ),
          if (dropdown) ...[
            const SizedBox(width: 4),
            const Icon(Icons.arrow_drop_down, size: 18, color: Colors.black54),
          ],
        ],
      ),
    );
  }
}
