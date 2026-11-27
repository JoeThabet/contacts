import 'dart:typed_data';

import 'package:contacts_app/App_Assets/Colors/app_colors.dart';
import 'package:contacts_app/App_Preferals/contacs.dart';
import 'package:contacts_app/App_Preferals/contacts_button.dart';
import 'package:contacts_app/App_Preferals/contacts_text_field.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';
// import your ContactsTextField and ContactsButton files here

class AddContactsScreen extends StatefulWidget {
  static const String routeName = '/addContacts';
  const AddContactsScreen({super.key});

  @override
  State<AddContactsScreen> createState() => _AddContactsScreenState();
}

class _AddContactsScreenState extends State<AddContactsScreen> {
  Uint8List? imageBytes;
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  Future<void> pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked == null) return; // user cancelled
    final bytes = await picked.readAsBytes();
    setState(() => imageBytes = bytes);
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.transparentColor,
      child: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.darkBlueColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
          ),
          child: Form(
            key: formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              children: [
                Row(
                  spacing: 8,
                  children: [
                    Container(
                      padding: EdgeInsetsGeometry.all(18),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.goldColor),
                      ),
                      child: GestureDetector(
                        onTap: pickImage,
                        child: Container(
                          width: 156,
                          height: 156,
                          clipBehavior: Clip.antiAlias,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppColors.goldColor),
                          ),
                          child: imageBytes == null
                              ? LottieBuilder.asset(
                                  'lib/App_Assets/Animation/image_picker.json',
                                )
                              : Image.memory(imageBytes!, fit: BoxFit.cover),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        children: [
                          Text(
                            'User Name',
                            style: TextStyle(
                              fontSize: 16,
                              color: AppColors.goldColor,
                            ),
                          ),
                          Divider(color: AppColors.goldColor),
                          Text(
                            'example@email.com',
                            style: TextStyle(
                              fontSize: 16,
                              color: AppColors.goldColor,
                            ),
                          ),
                          Divider(color: AppColors.goldColor),
                          Text(
                            '+200000000000',
                            style: TextStyle(
                              fontSize: 16,
                              color: AppColors.goldColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                ContactsTextField(
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Name is required';
                    }
                    if (!RegExp(
                      r'^[a-zA-Z\u0600-\u06FF ]+$',
                    ).hasMatch(value.trim())) {
                      return 'Name can only contain letters';
                    }
                    return null;
                  },
                  controller: nameController,
                  addUser: 'Enter User Name',
                  keyBoardType: TextInputType.name,
                ),
                SizedBox(height: 8),
                ContactsTextField(
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Email is required';
                    }
                    if (!RegExp(
                      r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                    ).hasMatch(value.trim())) {
                      return 'Enter a valid email';
                    }
                    return null;
                  },
                  controller: emailController,
                  addUser: 'Enter User Email',
                  keyBoardType: TextInputType.emailAddress,
                ),
                SizedBox(height: 8),
                ContactsTextField(
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Phone is required';
                    }
                    if (!RegExp(r'^\+?[0-9]{10,15}$').hasMatch(value.trim())) {
                      return 'Enter a valid phone number';
                    }
                    return null;
                  },
                  controller: phoneController,
                  addUser: 'Enter User Phone',
                  keyBoardType: TextInputType.number,
                ),
                SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ContactsButton(
                    buttonText: 'Enter User',
                    onPressed: () {
                      if (!formKey.currentState!.validate()) return;
                      Navigator.pop(
                        context,
                        Contacs(
                          name: nameController.text,
                          email: emailController.text,
                          number: phoneController.text,
                          imageBytes: imageBytes,
                        ),
                      );
                    },
                    bgColor: AppColors.goldColor,
                    fgColor: AppColors.darkBlueColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
