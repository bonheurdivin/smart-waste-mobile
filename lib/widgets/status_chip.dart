import 'package:flutter/material.dart';

class StatusChip extends StatelessWidget {
  final String status;

  const StatusChip({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color background;
    Color textColor;

    switch (status.toLowerCase()) {
      case 'scheduled':
        background = const Color(0xFFE3F2FD);
        textColor = const Color(0xFF1565C0);
        break;
      case 'en-route':
        background = const Color(0xFFFFF8E1);
        textColor = const Color(0xFFF57F17);
        break;
      case 'completed':
        background = const Color(0xFFE8F5E9);
        textColor = const Color(0xFF2E7D32);
        break;
      case 'missed':
        background = const Color(0xFFFFEBEE);
        textColor = const Color(0xFFC62828);
        break;
      case 'paid':
        background = const Color(0xFFE8F5E9);
        textColor = const Color(0xFF2E7D32);
        break;
      case 'unpaid':
        background = const Color(0xFFFFEBEE);
        textColor = const Color(0xFFC62828);
        break;
      case 'open':
        background = const Color(0xFFFFF8E1);
        textColor = const Color(0xFFF57F17);
        break;
      case 'resolved':
        background = const Color(0xFFE8F5E9);
        textColor = const Color(0xFF2E7D32);
        break;
      case 'pending':
        background = const Color(0xFFFFF8E1);
        textColor = const Color(0xFFF57F17);
        break;
      default:
        background = const Color(0xFFF3F4F6);
        textColor = const Color(0xFF6B7280);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: textColor,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}