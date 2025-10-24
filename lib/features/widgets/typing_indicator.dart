import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class TypingIndicator extends StatelessWidget {
  const TypingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(8),
      child: Row(
        children: [
          SpinKitThreeBounce(color: Colors.blue, size: 20),
          SizedBox(width: 10),
          Text('Preparando respuesta...'),
        ],
      ),
    );
  }
}
