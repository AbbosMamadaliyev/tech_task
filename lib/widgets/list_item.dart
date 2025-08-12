import 'dart:math';

import 'package:flutter/material.dart';

class ListItem extends StatelessWidget {
  final int random;
  const ListItem({super.key, required this.random});

  @override
  Widget build(BuildContext context) {
    return Container(height: 100, color: getRandomColor());
  }

  Color getRandomColor() {
    return Color.fromARGB(255, random, random, random);
  }
}
