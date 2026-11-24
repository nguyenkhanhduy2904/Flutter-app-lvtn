import 'package:flutter/material.dart';

class AppLoadingOverlay extends StatelessWidget {

  const AppLoadingOverlay({
    required this.isLoading,
    required this.child
  });

  final bool isLoading;
  final Widget child;



  @override
  Widget build(BuildContext context) {
     return Stack(
      children: [
        AbsorbPointer(
          absorbing: isLoading,
          child: child,
        ),

        if (isLoading) ...[
          const Positioned.fill(
            child: ModalBarrier(
              dismissible: false,
              color: Colors.black26,
            ),
          ),

          const Center(
            child: CircularProgressIndicator(),
          ),
        ],
      ],
    );
  }
}