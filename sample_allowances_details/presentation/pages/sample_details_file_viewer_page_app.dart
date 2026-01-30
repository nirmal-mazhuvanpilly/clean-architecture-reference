import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:sample_allowances/src/features/leave_management/leave_management_details/presentation/widgets/leave_details_app_widgets.dart';
import 'package:sample_allowances/src/routes/routes.dart';
import 'package:sample_allowances/src/ui/app_ui/widgets/app_ui_widgets.dart';
import 'package:sample_allowances/src/ui/themes/themes.dart';
import 'package:sample_allowances/src/utils/utils.dart';
import 'package:webview_flutter/webview_flutter.dart';

class SampleDetailsFileViewerPageApp extends ConsumerStatefulWidget {
  const SampleDetailsFileViewerPageApp({
    required this.base64String,
    required this.fileName,
    super.key,
  });

  final String base64String;
  final String fileName;

  @override
  ConsumerState<SampleDetailsFileViewerPageApp> createState() =>
      _LeaveDetailsFileViewerPageAppState();
}

class _LeaveDetailsFileViewerPageAppState
    extends ConsumerState<SampleDetailsFileViewerPageApp> {
  late final WebViewController webViewController;
  final ValueNotifier<bool> isLoading = ValueNotifier(true);
  final ValueNotifier<String?> _errorMessage = ValueNotifier(null);
  final ValueNotifier<String?> _pdfPath = ValueNotifier(null);

  @override
  void initState() {
    super.initState();
    unawaited(_initializeController());
    unawaited(loadFile());
  }

  Future<void> _initializeController() async {
    webViewController = WebViewController();

    await webViewController.enableZoom(true);
    await webViewController.setJavaScriptMode(
      JavaScriptMode.unrestricted,
    );
    await webViewController.setBackgroundColor(Colors.white);
    await webViewController.setNavigationDelegate(
      NavigationDelegate(onProgress: _handleWebViewProgress),
    );
  }

  Future<void> loadFile() async {
    try {
      final decodedBytes = base64Decode(widget.base64String);

      final path = await FileViewerService.saveBytesToTempFile(
        bytes: decodedBytes,
        fileName: widget.fileName,
      );

      final isPdf = path.toLowerCase().endsWith('.pdf');

      if (isPdf && Platform.isAndroid) {
        if (mounted) {
          _pdfPath.value = path;
        }
        return;
      }

      if (isImage(path) && Platform.isAndroid) {
        await webViewController.loadHtmlString(
          _getHtmlContent(path, decodedBytes),
        );
        return;
      }

      await webViewController.loadFile(path);
    } catch (e) {
      if (mounted) {
        _errorMessage.value = 'Error loading file';
      }
      isLoading.value = false;
    }
  }

  Future<void> _handleWebViewProgress(int progress) async {
    if (progress == 100) {
      await Future<void>.delayed(const Duration(milliseconds: 300));
      isLoading.value = false;
    }
  }

  @override
  void dispose() {
    isLoading.dispose();
    _errorMessage.dispose();
    _pdfPath.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorPalette.white,
      appBar: CnCommonAppBar(
        title: widget.fileName,
        backgroundColor: ColorPalette.primaryColor,
      ),
      body: ColoredBox(
        color: ColorPalette.primaryColor,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 24,
          ).copyWith(bottom: 38),
          decoration: const BoxDecoration(
            color: ColorPalette.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
          ),
          child: ValueListenableBuilder<String?>(
            valueListenable: _errorMessage,
            builder: (context, errorMessage, _) {
              if (errorMessage != null) {
                return Center(child: Text(errorMessage));
              }
              return Stack(
                children: [
                  ValueListenableBuilder<String?>(
                    valueListenable: _pdfPath,
                    builder: (context, pdfPath, _) {
                      if (pdfPath != null) {
                        return PDFView(
                          filePath: pdfPath,
                          swipeHorizontal: true,
                          autoSpacing: false,
                          pageFling: false,
                          onRender: (pages) {
                            isLoading.value = false;
                          },
                          onError: (error) {
                            _errorMessage.value = error.toString();
                            isLoading.value = false;
                          },
                          onPageError: (page, error) {
                            _errorMessage.value = '$page: $error';
                            isLoading.value = false;
                          },
                        );
                      }
                      return WebViewWidget(controller: webViewController);
                    },
                  ),
                  SizedBox(
                    width: double.maxFinite,
                    child: ValueListenableBuilder<bool>(
                      valueListenable: isLoading,
                      child: const SizedBox.shrink(),
                      builder: (context, value, child) {
                        return value
                            ? const Center(
                                child: CircularProgressIndicator(
                                  color: ColorPalette.primaryColor,
                                ),
                              )
                            : child!;
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
      bottomNavigationBar: LeaveDetailsFileDownloadBottomBarApp(
        base64String: widget.base64String,
        fileName: widget.fileName,
      ),
    );
  }

  bool isImage(String filePath) {
    final lowerCase = filePath.toLowerCase();
    return lowerCase.endsWith('.png') ||
        lowerCase.endsWith('.jpg') ||
        lowerCase.endsWith('.jpeg') ||
        lowerCase.endsWith('.webp');
  }

  String _getMimeType(String path) {
    if (path.endsWith('.png')) return 'image/png';
    if (path.endsWith('.jpg') || path.endsWith('.jpeg')) return 'image/jpeg';
    if (path.endsWith('.webp')) return 'image/webp';
    return 'application/octet-stream';
  }

  String _getHtmlContent(String filePath, Uint8List decodedBytes) {
    final mime = _getMimeType(filePath.toLowerCase());
    final base64 = base64Encode(decodedBytes);

    final html =
        '''
      <html>
        <body style="margin:0; padding:0; background:#fff;">
          <img 
            src="data:$mime;base64,$base64" 
            style="width:100%; height:auto;" 
          />
        </body>
      </html>
      ''';

    return html;
  }
}
