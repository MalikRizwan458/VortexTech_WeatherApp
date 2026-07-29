import 'package:flutter/material.dart';

class AppErrorWidget extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const AppErrorWidget({
    super.key,

    required this.message,

    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(25),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            // Error Icon
            Container(
              height: 90,

              width: 90,

              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),

                shape: BoxShape.circle,
              ),

              child: const Icon(Icons.cloud_off, size: 50, color: Colors.red),
            ),

            const SizedBox(height: 20),

            // Error Title
            const Text(
              "Oops!",

              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            // Error Message
            Text(
              message,

              textAlign: TextAlign.center,

              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),

            const SizedBox(height: 25),

            // Retry Button
            ElevatedButton.icon(
              onPressed: onRetry,

              icon: const Icon(Icons.refresh),

              label: const Text("Try Again"),

              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,

                  vertical: 14,
                ),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
