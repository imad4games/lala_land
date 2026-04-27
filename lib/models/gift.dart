import 'package:flutter/material.dart';

class Gift {
  final String name;
  final double price;
  final IconData icon;
  int stock;

  Gift({
    required this.name,
    required this.price,
    required this.icon,
    this.stock = 50,
  });
}