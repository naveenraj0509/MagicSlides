import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/auth_viewmodel.dart';
import '../viewmodels/presentation_viewmodel.dart';
import '../widgets/topic_input_widget.dart';
import '../widgets/template_selection_widget.dart';
import '../widgets/advanced_options_widget.dart';
import '../widgets/generate_button_widget.dart';
import '../widgets/error_display_widget.dart';
import '../widgets/download_button_widget.dart';
import 'login_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final TextEditingController _topicController = TextEditingController();

  @override
  void dispose() {
    _topicController.dispose();
    super.dispose();
  }

  void _handleGenerate(BuildContext context) async {
    final authViewModel = context.read<AuthViewModel>();
    final presentationViewModel = context.read<PresentationViewModel>();

    final userEmail = authViewModel.currentUser?.email ?? '';
    if (userEmail.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('User email not found')));
      return;
    }

    final success = await presentationViewModel.generatePresentation(userEmail);

    if (success && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Presentation generated successfully!'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  void _handleDownload(BuildContext context) async {
    final presentationViewModel = context.read<PresentationViewModel>();
    final success = await presentationViewModel.downloadPresentation();

    if (success && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Presentation downloaded successfully!'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('MagicSlides'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<PresentationViewModel>().reset();
              _topicController.clear();
            },
            tooltip: 'Reset',
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              final authViewModel = context.read<AuthViewModel>();
              await authViewModel.signOut();

              if (context.mounted) {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => const LoginView()),
                );
              }
            },
            tooltip: 'Logout',
          ),
        ],
      ),
      body: Consumer<PresentationViewModel>(
        builder: (context, viewModel, child) {
          // Update topic controller when viewModel changes
          if (_topicController.text != viewModel.topic) {
            _topicController.text = viewModel.topic;
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  children: [
                    Icon(
                      Icons.slideshow_rounded,
                      size: 32,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'Generate Presentation',
                      style: theme.textTheme.displayMedium,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Consumer<AuthViewModel>(
                  builder: (context, authViewModel, child) {
                    return Text(
                      'Logged in as ${authViewModel.currentUser?.email ?? 'User'}',
                      style: theme.textTheme.bodyMedium,
                    );
                  },
                ),
                const SizedBox(height: 24),

                // Error Display
                ErrorDisplayWidget(
                  errorMessage: viewModel.error,
                  onDismiss: () => viewModel.clearError(),
                ),
                if (viewModel.error != null) const SizedBox(height: 16),

                // Topic Input
                TopicInputWidget(controller: _topicController, errorText: null),
                const SizedBox(height: 24),

                // Template Selection
                TemplateSelectionWidget(
                  selectedType: viewModel.templateType,
                  onChanged: (type) {
                    viewModel.setTemplateType(type);
                    viewModel.setTopic(_topicController.text);
                  },
                ),
                const SizedBox(height: 24),

                // Advanced Options (conditionally shown)
                const AdvancedOptionsWidget(),
                if (viewModel.isEditableTemplate) const SizedBox(height: 24),

                // Generate Button
                GenerateButtonWidget(
                  onPressed: () {
                    viewModel.setTopic(_topicController.text);
                    _handleGenerate(context);
                  },
                  isLoading: viewModel.isLoading,
                  isEnabled: _topicController.text.trim().isNotEmpty,
                ),

                // Show download section if presentation is generated
                if (viewModel.generatedFileUrl != null) ...[
                  const SizedBox(height: 24),
                  const Divider(),
                  const SizedBox(height: 24),

                  // Success Message
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.green[50],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.green[200]!),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.check_circle,
                          color: Colors.green[700],
                          size: 32,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Presentation Ready!',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green[900],
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Your presentation has been generated successfully.',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.green[800],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Download Button
                  DownloadButtonWidget(
                    onPressed: () => _handleDownload(context),
                    isLoading: viewModel.isLoading,
                    filePath: viewModel.localFilePath,
                  ),
                ],

                const SizedBox(height: 24),
              ],
            ),
          );
        },
      ),
    );
  }
}
