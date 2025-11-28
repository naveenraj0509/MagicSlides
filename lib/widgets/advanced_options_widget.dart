import 'package:flutter/material.dart';
import '../services/api/api_constants.dart';
import '../viewmodels/presentation_viewmodel.dart';
import 'package:provider/provider.dart';

class AdvancedOptionsWidget extends StatefulWidget {
  const AdvancedOptionsWidget({super.key});

  @override
  State<AdvancedOptionsWidget> createState() => _AdvancedOptionsWidgetState();
}

class _AdvancedOptionsWidgetState extends State<AdvancedOptionsWidget> {
  bool _showWatermarkOptions = false;

  @override
  Widget build(BuildContext context) {
    return Consumer<PresentationViewModel>(
      builder: (context, viewModel, child) {
        if (!viewModel.isEditableTemplate) {
          return const SizedBox.shrink();
        }

        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.black12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Advanced Options',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 16),

              // Slide Count
              _buildSlideCountSlider(viewModel),
              const SizedBox(height: 16),

              // Language
              _buildDropdown(
                label: 'Language',
                value: viewModel.language,
                items: ApiConstants.languages.entries
                    .map(
                      (e) =>
                          DropdownMenuItem(value: e.key, child: Text(e.value)),
                    )
                    .toList(),
                onChanged: (value) => viewModel.setLanguage(value!),
              ),
              const SizedBox(height: 16),

              // Template
              _buildDropdown(
                label: 'Template',
                value: viewModel.selectedTemplate,
                items: ApiConstants.availableTemplates
                    .map(
                      (template) => DropdownMenuItem(
                        value: template,
                        child: Text(template),
                      ),
                    )
                    .toList(),
                onChanged: (value) => viewModel.setSelectedTemplate(value!),
              ),
              const SizedBox(height: 16),

              // Model
              _buildDropdown(
                label: 'AI Model',
                value: viewModel.model,
                items: ApiConstants.aiModels
                    .map(
                      (model) => DropdownMenuItem(
                        value: model,
                        child: Text(model.toUpperCase()),
                      ),
                    )
                    .toList(),
                onChanged: (value) => viewModel.setModel(value!),
              ),
              const SizedBox(height: 16),

              // Presentation For
              _buildDropdown(
                label: 'Presentation For',
                value: viewModel.presentationFor,
                items: ApiConstants.presentationTypes
                    .map(
                      (type) => DropdownMenuItem(
                        value: type,
                        child: Text(type[0].toUpperCase() + type.substring(1)),
                      ),
                    )
                    .toList(),
                onChanged: (value) => viewModel.setPresentationFor(value!),
              ),
              const SizedBox(height: 16),

              // Toggle Options
              const Text(
                'Image Options',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              _buildSwitch(
                'AI Images',
                viewModel.aiImages,
                (value) => viewModel.setAiImages(value),
              ),
              _buildSwitch(
                'Image on Each Slide',
                viewModel.imageOnEachSlide,
                (value) => viewModel.setImageOnEachSlide(value),
              ),
              _buildSwitch(
                'Google Images',
                viewModel.googleImages,
                (value) => viewModel.setGoogleImages(value),
              ),
              _buildSwitch(
                'Google Text',
                viewModel.googleText,
                (value) => viewModel.setGoogleText(value),
              ),

              const SizedBox(height: 16),

              // Watermark Options (Collapsible)
              _buildWatermarkSection(viewModel),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSlideCountSlider(PresentationViewModel viewModel) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Slide Count',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            Text(
              '${viewModel.slideCount}',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
        Slider(
          value: viewModel.slideCount.toDouble(),
          min: 1,
          max: 50,
          divisions: 49,
          activeColor: Colors.black87,
          thumbColor: Colors.black87,
          onChanged: (value) => viewModel.setSlideCount(value.toInt()),
        ),
      ],
    );
  }

  Widget _buildDropdown({
    required String label,
    required String value,
    required List<DropdownMenuItem<String>> items,
    required Function(String?) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          initialValue: value,
          items: items,
          onChanged: onChanged,
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 8,
            ),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
      ],
    );
  }

  Widget _buildSwitch(String label, bool value, Function(bool) onChanged) {
    return SwitchListTile(
      title: Text(label, style: const TextStyle(fontSize: 14)),
      value: value,
      onChanged: onChanged,
      activeTrackColor: Colors.black87,
      contentPadding: EdgeInsets.zero,
      dense: true,
    );
  }

  Widget _buildWatermarkSection(PresentationViewModel viewModel) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: () {
            setState(() {
              _showWatermarkOptions = !_showWatermarkOptions;
            });
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Watermark Options',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              Icon(
                _showWatermarkOptions
                    ? Icons.keyboard_arrow_up
                    : Icons.keyboard_arrow_down,
                color: Colors.black87,
              ),
            ],
          ),
        ),
        if (_showWatermarkOptions) ...[
          const SizedBox(height: 12),
          _buildTextField(
            label: 'Brand URL',
            hint: 'https://example.com/logo.png',
            onChanged: (value) =>
                viewModel.setBrandUrl(value.isEmpty ? null : value),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  label: 'Width',
                  hint: '100',
                  keyboardType: TextInputType.number,
                  onChanged: (value) => viewModel.setWatermarkWidth(
                    value.isEmpty ? null : int.tryParse(value),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildTextField(
                  label: 'Height',
                  hint: '100',
                  keyboardType: TextInputType.number,
                  onChanged: (value) => viewModel.setWatermarkHeight(
                    value.isEmpty ? null : int.tryParse(value),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildTextField(
            label: 'Position',
            hint: 'bottom-right',
            onChanged: (value) =>
                viewModel.setWatermarkPosition(value.isEmpty ? null : value),
          ),
        ],
      ],
    );
  }

  Widget _buildTextField({
    required String label,
    required String hint,
    TextInputType? keyboardType,
    required Function(String) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 4),
        TextField(
          keyboardType: keyboardType,
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: hint,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 8,
            ),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
      ],
    );
  }
}
