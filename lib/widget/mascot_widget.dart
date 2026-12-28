
import 'package:flutter/material.dart';

class MascotWidget extends StatelessWidget {
  final double size;

  const MascotWidget({
    super.key,
    this.size = 150,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/mascot.png',
      width: size,
      height: size,
      fit: BoxFit.contain,
    );
  }
}
