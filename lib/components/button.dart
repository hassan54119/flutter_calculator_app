import 'package:calculator/components/text.dart';
import 'package:flutter/material.dart';

class Mybutton extends StatelessWidget {
  final String textie;
  final Color color1;
  final VoidCallback onpress;
  const Mybutton({
    required this.onpress,
    super.key,
    this.textie = "Clear",
    this.color1 = Colors.amber,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
      child: InkWell(
        onTap: onpress,
        child: Container(
          width: 80,
          height: 80,
        
          decoration: BoxDecoration(color: color1, shape: BoxShape.circle),
          child: Center(child: Text(textie, style: AppStyles.stylo)),
        ),
      ),
    );
  }
}
