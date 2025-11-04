import 'dart:html' as html;
import 'dart:ui_web' as ui_web;
import 'package:flutter/material.dart';

class CkEditorView extends StatefulWidget {
  final String? initialHtml;
  final Function(String html)? onChanged;

  const CkEditorView({Key? key, this.initialHtml, this.onChanged})
      : super(key: key);

  @override
  State<CkEditorView> createState() => _CkEditorViewState();
}

class _CkEditorViewState extends State<CkEditorView> {
  late final String viewId;
  late html.IFrameElement _iframeElement;

  @override
  void initState() {
    super.initState();
    viewId = 'ck-editor-view-${DateTime.now().millisecondsSinceEpoch}';
    final content = widget.initialHtml ?? '';

    _iframeElement = html.IFrameElement()
      ..style.border = 'none'
      ..srcdoc = '''
      <!DOCTYPE html>
      <html>
        <head>
          <script src="https://cdn.ckeditor.com/ckeditor5/41.2.0/classic/ckeditor.js"></script>
          <style>
            body { margin: 0; padding: 0; }
            #editor { height: 300px; }
          </style>
        </head>
        <body>
          <div id="editor">${content}</div>
          <script>
            ClassicEditor.create(document.querySelector('#editor')).then(editor => {
              editor.model.document.on('change:data', () => {
                window.parent.postMessage(editor.getData(), '*');
              });
            }).catch(console.error);
          </script>
        </body>
      </html>
      ''';

    ui_web.platformViewRegistry.registerViewFactory(viewId, (int id) => _iframeElement);

    html.window.onMessage.listen((event) {
      if (event.data is String) {
        widget.onChanged?.call(event.data);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return HtmlElementView(viewType: viewId);
  }
}
