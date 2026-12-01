import 'package:flutter/material.dart';
import 'package:soor/features/bookings/data/booking.dart';
import 'package:soor/core/theme/colors/app_colors.dart';

const mockBookings = <Booking>[
  Booking(
    id: '#12336455',
    price: '1600 ريال',
    time: 'اليوم من 8:00 ص إلى 11:00 ص',
    status: 'قبول الحجز',
    statusColor: AppColors.oceanTeal,
    additionalTimeHours: 3,
  ),
  Booking(
    id: '#12336455',
    price: '1600 ريال',
    time: 'اليوم من 8:00 ص إلى 11:00 ص',
    status: 'وصول الحارس',
    statusColor: Color(0xFFE86D00),
    additionalTimeHours: 3,
  ),
  Booking(
    id: '#12336455',
    price: '1600 ريال',
    time: 'اليوم من 8:00 ص إلى 11:00 ص',
    status: 'منتهي',
    statusColor: Color(0xFF00A66A),
    canRate: true,
  ),
];
