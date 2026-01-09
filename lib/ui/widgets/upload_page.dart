import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:photo_view/photo_view.dart';
import 'package:my_app/ui/widgets/fullscreen_widget.dart';
import 'package:my_app/provider/image_provider.dart';

class UploadPage extends ConsumerWidget {
  const UploadPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final File? image = ref.watch(imageUploadProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Upload JPG")),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// Image Preview
            if (image != null)
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => FullscreenImageView(image: image),
                    ),
                  );
                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.file(
                    image,
                    width: 200,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),
              )
            else
              const Text("No image selected"),

            const SizedBox(height: 20),

            /// Pick Button
            ElevatedButton(
              onPressed: () =>
                  ref.read(imageUploadProvider.notifier).pickImage(),
              child: const Text("Pick JPG"),
            ),

            const SizedBox(height: 8),

            /// Clear Button
            if (image != null)
              TextButton(
                onPressed: () =>
                    ref.read(imageUploadProvider.notifier).clearImage(),
                child: const Text("Remove"),
              ),
          ],
        ),
      ),
    );
  }
}
