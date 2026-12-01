import 'package:flutter/material.dart';

class Booking {
  const Booking({
    required this.id,
    required this.price,
    required this.time,
    required this.status,
    required this.statusColor,
    this.canRate = false,
    this.guardCount = 3,
    this.orderAmount = 1500,
    this.serviceFee = 50,
    this.additionalTimeHours,
    this.additionalTimeFee = 50,
  });

  final String id;
  final String price;
  final String time;
  final String status;
  final Color statusColor;
  final bool canRate;
  final int guardCount;
  final int orderAmount;
  final int serviceFee;
  final int? additionalTimeHours;
  final int additionalTimeFee;

  int get totalAmount =>
      orderAmount +
      serviceFee +
      (additionalTimeHours == null ? 0 : additionalTimeFee);
}
