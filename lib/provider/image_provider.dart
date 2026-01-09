import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

final imageUploadProvider =
    NotifierProvider<ImageUploadNotifier, File?>(
  ImageUploadNotifier.new,
);

class ImageUploadNotifier extends Notifier<File?> {
  final ImagePicker _picker = ImagePicker();

  @override
  File? build() => null;

  Future<void> pickImage() async {
    final XFile? picked =
        await _picker.pickImage(source: ImageSource.gallery);

    if (picked == null) return;

    state = File(picked.path);
  }

  void clearImage() {
    state = null;
  }
}