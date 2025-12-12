import 'package:flutter/material.dart';

Widget salesCard({
  required String title,
  required String totalFormatted,
  required String subtitle,
  IconData icon = Icons.attach_money,
}) {
  return Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: const Color(0xFF0d1b2a),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(
                color: Colors.white70,
                fontSize: 14,
              ),
            ),
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white12,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 18,
                color: Colors.white70,
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        Text(
          totalFormatted,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 12),

        Text(
          subtitle,
          style: TextStyle(
            color: Colors.white54,
            fontSize: 13,
          ),
        )
      ],
    ),
  );
}
