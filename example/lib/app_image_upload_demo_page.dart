import 'package:material_ui/material_ui.dart';
import 'package:ui_component_flutter/ui_component_flutter.dart';
import 'docs/input_and_selection_docs.dart';
import 'widgets/code_preview_dialog.dart';

class AppImageUploadDemoPage extends StatefulWidget {
  const AppImageUploadDemoPage({super.key});

  @override
  State<AppImageUploadDemoPage> createState() => _AppImageUploadDemoPageState();
}

class _AppImageUploadDemoPageState extends State<AppImageUploadDemoPage> {
  String? _selectedImagePath;
  String? _profileLocalPath;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'App Image Upload',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontSize: size(20),
          ),
        ),
        actions: const [
          DemoCodeActionButton(doc: imageUploadDoc),
        ],
      ),
      backgroundColor: context.uiTheme.background,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppSpacing.md),
        child: Column(
          children: [
            const DemoSectionHeader(
              title: '1. Update Foto (URL + Lokal)',
              doc: imageUploadDoc,
              exampleIndex: 0,
            ),
            AppImageUpload(
              title: 'Update Profile Picture',
              subtitle: 'PNG, JPG, or JPEG (Max 5MB)',
              initialImageUrl: 'https://i.pravatar.cc/300',
              localImagePath: _profileLocalPath,
              onImageSelected: (path) {
                setState(() {
                  _profileLocalPath = path;
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('New image picked: $path')),
                );
              },
              onCancel: () {
                setState(() {
                  _profileLocalPath = null;
                });
              },
            ),
            SizedBox(height: size(24)),
            AppImageUpload(
              title: 'Upload Profile Picture',
              subtitle: 'PNG, JPG, or JPEG (Max 5MB)',
              localImagePath: _selectedImagePath,
              onImageSelected: (path) {
                setState(() {
                  _selectedImagePath = path;
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Image Selected!')),
                );
              },
              onCancel: () {
                if (_selectedImagePath != null) {
                  setState(() {
                    _selectedImagePath = null;
                  });
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Upload Canceled')),
                  );
                }
              },
            ),
            SizedBox(height: size(24)),
            const DemoSectionHeader(
              title: '2. Kamera Saja',
              doc: imageUploadDoc,
              exampleIndex: 1,
            ),
            AppImageUpload(
              title: 'Upload Document (Camera Only)',
              subtitle: 'Take a clear photo of your ID card',
              sourceGallery: false,
              primaryButtonText: 'Open Camera',
              onImageSelected: (path) {
                AppDialog.show(
                  context,
                  variant: AppDialogVariant.success,
                  title: 'Success',
                  description: 'Document image captured: $path',
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
