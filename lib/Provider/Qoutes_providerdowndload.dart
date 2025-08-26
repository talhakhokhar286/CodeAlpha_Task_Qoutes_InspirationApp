import 'package:screenshot/screenshot.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:flutter/material.dart';

class QoutesProviderdowndload extends ChangeNotifier {
  // Screenshot controller add karo
  final ScreenshotController screenshotController = ScreenshotController();

  get currentQuote => null;

  // ... baaki aapka code

  Future<void> saveQuoteAsImage(
    BuildContext context,
    Widget quoteWidget,
  ) async {
    final image = await screenshotController.captureFromWidget(
      Material(child: Center(child: quoteWidget)),
    );

    final dir = await getApplicationDocumentsDirectory();
    final file = File(
      '${dir.path}/quote_${DateTime.now().millisecondsSinceEpoch}.png',
    );
    await file.writeAsBytes(image);

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Quote image saved to ${file.path}")),
      );
    }
  }
}
