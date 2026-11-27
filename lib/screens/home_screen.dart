import 'package:contacts_app/App_Assets/Colors/app_colors.dart';
import 'package:contacts_app/App_Preferals/contacs.dart';
import 'package:contacts_app/App_Preferals/contacts_card.dart';
import 'package:contacts_app/screens/add_contacts_screen.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = '/home';
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Contacs> contacts = [];
  Future<void> openAddSheet() async {
    final result = await showModalBottomSheet<Contacs>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const AddContactsScreen(),
    );
    debugPrint('result: $result');
    if (result != null) {
      setState(() => contacts.add(result));
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.darkBlueColor,
        appBar: AppBar(
          backgroundColor: AppColors.darkBlueColor,
          leading: Image(
            image: AssetImage(('lib/App_Assets/images/routeLogo.png')),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: contacts.length < 6
            ? FloatingActionButton(
                onPressed: openAddSheet,
                backgroundColor: AppColors.goldColor,
                foregroundColor: AppColors.darkBlueColor,
                child: Icon(Icons.add),
              )
            : null,
        body: contacts.isEmpty
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Lottie.asset(
                    'lib/App_Assets/Animation/list_animation.json',
                    frameRate: FrameRate(120),
                    width: MediaQuery.of(context).size.width * 0.6,
                  ),
                  Text(
                    'There is No Contacts Added Here',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: AppColors.goldColor,
                    ),
                  ),
                ],
              )
            : ListView.builder(
                itemCount: contacts.length,
                itemBuilder: (context, index) {
                  // ignore: unused_local_variable
                  final contact = contacts[index];
                  return ContactCard(
                    contact: contacts[index],
                    onDelete: () => setState(() => contacts.removeAt(index)),
                  );
                },
              ),
      ),
    );
  }
}
