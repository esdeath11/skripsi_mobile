import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class SiparLoading extends StatelessWidget {
  const SiparLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: LoadingAnimationWidget.flickr(
        leftDotColor: Colors.blue[300]!,
        rightDotColor: Colors.blue,
        size: 36,
      ),
    );
  }
}
