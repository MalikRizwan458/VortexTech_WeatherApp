import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          // Loading Animation
          const SpinKitFadingCircle(color: Colors.blue, size: 70),

          const SizedBox(height: 20),

          // Loading Text
          const Text(
            "Fetching Weather...",

            style: TextStyle(
              fontSize: 18,

              fontWeight: FontWeight.w600,

              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
