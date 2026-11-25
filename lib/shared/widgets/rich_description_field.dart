import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart' as quill;
import 'package:vsc_quill_delta_to_html/vsc_quill_delta_to_html.dart';

import '../../res/theme/app_colors.dart';

/// Wraps a [quill.QuillController] and exposes the document as the HTML
/// string the backend expects (mirrors reacttemplate's RichTextEditor,
/// which also submits sanitized HTML for unit descriptions).
class RichDescriptionController {
  final quill.QuillController quillController = quill.QuillController.basic();

  bool get isEmpty => quillController.document.isEmpty();

  String toHtml() {
    final ops = quillController.document.toDelta().toJson();
    final converter = QuillDeltaToHtmlConverter(ops.cast<Map<String, dynamic>>());
    return converter.convert();
  }

  void dispose() => quillController.dispose();
}

/// A bordered rich-text input matching the app's other form fields, with a
/// compact formatting toolbar (bold/italic/underline/lists).
class RichDescriptionField extends StatelessWidget {
  final RichDescriptionController controller;

  const RichDescriptionField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceMuted,
        borderRadius: BorderRadius.circular(12),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          quill.QuillSimpleToolbar(
            controller: controller.quillController,
            config: const quill.QuillSimpleToolbarConfig(
              showFontFamily: false,
              showFontSize: false,
              showSubscript: false,
              showSuperscript: false,
              showSmallButton: false,
              showStrikeThrough: false,
              showInlineCode: false,
              showColorButton: false,
              showBackgroundColorButton: false,
              showClearFormat: false,
              showAlignmentButtons: false,
              showHeaderStyle: false,
              showCodeBlock: false,
              showQuote: false,
              showIndent: false,
              showLink: false,
              showUndo: false,
              showRedo: false,
              showDividers: false,
              showSearchButton: false,
              multiRowsDisplay: false,
            ),
          ),
          const Divider(height: 1, color: AppColors.border),
          SizedBox(
            height: 120,
            child: quill.QuillEditor.basic(
              controller: controller.quillController,
              config: const quill.QuillEditorConfig(
                padding: EdgeInsets.all(10),
                placeholder: 'Describe your requirements…',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
