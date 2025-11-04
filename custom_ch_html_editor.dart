import 'package:cocoon/res/constants/imports.dart';
import 'package:flutter/material.dart';

import 'chWidget.dart';

class CustomChHtmlWidget extends StatelessWidget {
  final String initialHtml;
  final Function(String)? onChanged;
  final String? Function(String?)? validator;

  const CustomChHtmlWidget({
    Key? key,
    this.initialHtml = '',
    this.onChanged,
    this.validator,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FormField<String>(
      validator: validator,
      initialValue: initialHtml,
      builder: (field) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 250,
              width: double.infinity,
              child: CkEditorView(
                key: ValueKey(initialHtml),
                initialHtml: initialHtml,
                onChanged: (value) {
                  field.didChange(value);
                  onChanged?.call(value);
                },
              ),
            ),
            if (field.hasError)
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Text(
                  field.errorText!,
                  style: TextStyle(color: context.error),
                ),
              ),
          ],
        );
      },
    );
  }
}

