import 'package:contacts_app/App_Assets/Colors/app_colors.dart';
import 'package:contacts_app/App_Preferals/contacs.dart';
import 'package:flutter/material.dart';

class ContactCard extends StatelessWidget {
  final Contacs contact;
  final VoidCallback onDelete;

  const ContactCard({super.key, required this.contact, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.goldColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          if (contact.imageBytes != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.memory(
                contact.imageBytes!,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          Text(contact.name,
              style: TextStyle(fontSize: 20, color: AppColors.darkBlueColor)),
          Row(spacing: 8, children: [
            Icon(Icons.email, color: AppColors.darkBlueColor),
            Text(contact.email, style: TextStyle(color: AppColors.darkBlueColor)),
          ]),
          Row(spacing: 8, children: [
            Icon(Icons.phone, color: AppColors.darkBlueColor),
            Text(contact.number, style: TextStyle(color: AppColors.darkBlueColor)),
          ]),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: onDelete,
              icon: const Icon(Icons.delete),
              label: const Text('Delete'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xffEE403D),
                foregroundColor: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}