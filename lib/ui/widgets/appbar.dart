import 'package:flutter/material.dart';

class MyAppBar extends StatelessWidget {
  // final String userName;
  final List<Widget>? prefixWidgets;
  final List<Widget>? suffixWidgets;
  final bool showSpacer;
  const MyAppBar({
    super.key,
    // required this.userName,
    this.prefixWidgets,
    this.suffixWidgets,
    this.showSpacer = true,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(vertical: 2),
      child: Row(
        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (prefixWidgets != null) ...prefixWidgets!,
          if (showSpacer) Spacer(),
          if (suffixWidgets != null) ...suffixWidgets!,
          // Expanded(
          //   child: Text(
          //     'Hello,$userName!',
          //     style: TextStyle(fontWeight: FontWeight.w600, fontSize: 25),
          //     overflow: TextOverflow.ellipsis,
          //   ),

          // ),
          // OutlinedButton(
          //   onPressed: () => {
          //     Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false),
          //   },
          //   style: OutlinedButton.styleFrom(
          //     shape: RoundedRectangleBorder(
          //       borderRadius: BorderRadius.circular(0),
          //     ),
          //     // fixedSize: Size(100, 20),
          //   ),
          //   child: Text("Log Out", style: TextStyle(color: Colors.black)),
          // ),
        ],
      ),
    );
  }
}
