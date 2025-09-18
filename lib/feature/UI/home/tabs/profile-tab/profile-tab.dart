import 'package:flutter/material.dart';

import '../../../../../core/utils/app-colors.dart';
import '../../../../../core/utils/app-styles.dart';
import '../../../widgets/custom-text-form-field.dart';


class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {

  final fullNameController =
  TextEditingController(text: "Mohamed Mohamed Nabil");
  final emailController =
  TextEditingController(text: "mohamed.N@gmail.com");
  final passwordController =
  TextEditingController(text: "*******************");
  final mobileController =
  TextEditingController(text: "01122118855");
  final addressController =
  TextEditingController(text: "6th October, street 11.....");


  bool isEditingName = false;
  bool isEditingEmail = false;
  bool isEditingPassword = false;
  bool isEditingMobile = false;
  bool isEditingAddress = false;

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.05, vertical: 20),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Route",
                  style: AppStyles.bold22primary.copyWith(fontFamily: "Pacifico"),
                ),
                SizedBox(height: 20),
                Text("Welcome, Mohamed", style: AppStyles.bold18primary),
                Text("mohamed.N@gmail.com", style: AppStyles.med16grey),
          
                SizedBox(height: 30),
          
                _buildProfileItem(
                  title: "Your full name",
                  controller: fullNameController,
                  isEditing: isEditingName,
                  onEdit: () => setState(() => isEditingName = true),
                  onSave: () => setState(() => isEditingName = false),
                ),
                _buildProfileItem(
                  title: "Your E-mail",
                  controller: emailController,
                  isEditing: isEditingEmail,
                  onEdit: () => setState(() => isEditingEmail = true),
                  onSave: () => setState(() => isEditingEmail = false),
                ),
                _buildProfileItem(
                  title: "Your password",
                  controller: passwordController,
                  isEditing: isEditingPassword,
                  obscureText: true,
                  onEdit: () => setState(() => isEditingPassword = true),
                  onSave: () => setState(() => isEditingPassword = false),
                ),
                _buildProfileItem(
                  title: "Your mobile number",
                  controller: mobileController,
                  isEditing: isEditingMobile,
                  onEdit: () => setState(() => isEditingMobile = true),
                  onSave: () => setState(() => isEditingMobile = false),
                ),
                _buildProfileItem(
                  title: "Your Address",
                  controller: addressController,
                  isEditing: isEditingAddress,
                  onEdit: () => setState(() => isEditingAddress = true),
                  onSave: () => setState(() => isEditingAddress = false),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileItem({
    required String title,
    required TextEditingController controller,
    required bool isEditing,
    required VoidCallback onEdit,
    required VoidCallback onSave,
    bool obscureText = false,
  }) {
    return Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            Text(title, style: AppStyles.bold16primary),
        SizedBox(height: 8),

        isEditing
            ? Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.primaryColor,
              width: 1.5,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: CustomTextFormField(
                  controller: controller,
                  obscureText: obscureText,
                  hintStyle: AppStyles.med14primary,
                  borderRadius: 16,
                  obscuringCharacter: "*",
                ),
              ),
              GestureDetector(
                onTap: onSave,
                child: Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: Icon(Icons.check,
                      color: AppColors.primaryColor),
                ),
              ),
            ],
          ),
        )
            : Container(
        padding: const EdgeInsets.symmetric(
        horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
       borderRadius: BorderRadius.circular(16),
     border: Border.all(
     color: AppColors.primaryColor, width: 1.5),
      ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                  child: Text(controller.text,
                      style: AppStyles.med14primary)),
              GestureDetector(
                onTap: onEdit,
                child: Icon(Icons.edit,
                    color: AppColors.primaryColor),
              ),
            ],
          ),
        ),
            ],
        ),
    );
  }
}

