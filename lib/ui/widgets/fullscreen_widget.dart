import 'dart:io';                       // For File
import 'package:flutter/material.dart'; 
import 'package:photo_view/photo_view.dart';
class FullscreenImageView extends StatelessWidget {
  final File image;

  const FullscreenImageView({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(backgroundColor: Colors.black),
      body: PhotoView(
        imageProvider: FileImage(image),
        minScale: PhotoViewComputedScale.contained,
        maxScale: PhotoViewComputedScale.covered * 3,
      ),
    );
  }
}
