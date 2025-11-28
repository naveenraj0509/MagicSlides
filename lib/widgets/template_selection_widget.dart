import 'package:flutter/material.dart';
import '../viewmodels/presentation_viewmodel.dart';

class TemplateSelectionWidget extends StatelessWidget {
  final TemplateType selectedType;
  final Function(TemplateType) onChanged;

  const TemplateSelectionWidget({
    super.key,
    required this.selectedType,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Template Type',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _TemplateOption(
                title: 'Default Template',
                subtitle: 'Quick generation',
                icon: Icons.flash_on,
                isSelected: selectedType == TemplateType.defaultTemplate,
                onTap: () => onChanged(TemplateType.defaultTemplate),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _TemplateOption(
                title: 'Editable Template',
                subtitle: 'Custom options',
                icon: Icons.tune,
                isSelected: selectedType == TemplateType.editableTemplate,
                onTap: () => onChanged(TemplateType.editableTemplate),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _TemplateOption extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _TemplateOption({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? Colors.black87 : Colors.white,
          border: Border.all(
            color: isSelected ? Colors.black87 : Colors.black26,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : Colors.black87,
              size: 32,
            ),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.white : Colors.black87,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                color: isSelected ? Colors.white70 : Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
