import 'dart:io';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hive/hive.dart';
import 'package:image_picker/image_picker.dart';
import 'package:taskati/core/constants/app_images.dart';
import 'package:taskati/core/constants/functions/dialog.dart';
import 'package:taskati/core/constants/functions/navigation.dart';
import 'package:taskati/core/services/local_helper.dart';
import 'package:taskati/core/utils/colors.dart';
import 'package:taskati/core/widgets/custom_text_field.dart';
import 'package:taskati/core/widgets/main_button.dart';
import 'package:taskati/features/home/page/home_screen.dart';

class UploadScreen extends StatefulWidget {
  const UploadScreen({super.key});

  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
  String path = '';
  var namecontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          TextButton(
            onPressed: () {
              if (path.isNotEmpty && namecontroller.text.isNotEmpty) {
                LocalHelper.putUserData(namecontroller.text, path);
                // push to home screen
                pushWithReplacement(context, HomeScreen());
              } else if (path.isNotEmpty && namecontroller.text.isEmpty) {
                showErrorDialog(context, 'Please Enter Your Name');
              } else if (path.isEmpty && namecontroller.text.isNotEmpty) {
                showErrorDialog(context, 'Please Upload Your Image');
              } else {
                showErrorDialog(
                  context,
                  'Please Enter Your Name and Upload Your Image',
                );
              }
            },
            child: Text('Done'),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 80,
                  backgroundColor: AppColors.PrimaryColor,
                  backgroundImage: path.isNotEmpty
                      ? FileImage(File(path))
                      : AssetImage(AppImages.emptyUser),
                ),
                Gap(20),
                MainButton(
                  width: 300,
                  onPressed: () async {
                    await UploadImage(isCamera: true);
                  },
                  text: 'Upload from camera',
                ),
                Gap(15),
                MainButton(
                  width: 300,
                  onPressed: () async {
                    await UploadImage(isCamera: false);
                  },
                  text: 'Upload from gallery',
                ),
                Gap(20),
                Divider(),
                Gap(20),
                CustomTextField(
                  controller: namecontroller,
                  hint: 'Enter Your Name',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> UploadImage({required bool isCamera}) async {
    XFile? file = await ImagePicker().pickImage(
      source: isCamera ? ImageSource.camera : ImageSource.gallery,
    );

    if (file != null) {
      setState(() {
        path = file.path;
      });
    }
  }
}
