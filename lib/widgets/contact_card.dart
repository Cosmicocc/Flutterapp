import 'package:flutter/material.dart';

class ContactCard extends StatelessWidget {
  final String name;
  final String date;
  final bool isActive;
  final VoidCallback onTap;

  const ContactCard({
    super.key,
    required this.name,
    required this.date,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: isActive ? const Color(0xFF50E3C2) : const Color(0xFFFF5252),
          radius: 6,
        ),
        title: Text(
          name,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: Text(
          date,
          style: TextStyle(
            color: Colors.white.withOpacity(0.5),
            fontSize: 12,
          ),
        ),
        trailing: Text(
          isActive ? 'Exitoso' : 'Cancelado',
          style: TextStyle(
            color: isActive ? const Color(0xFF50E3C2) : const Color(0xFFFF5252),
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}
