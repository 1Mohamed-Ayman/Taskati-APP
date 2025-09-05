import 'package:flutter/material.dart';
import 'package:taskati/core/utils/colors.dart';
import 'package:taskati/core/utils/text_styles.dart';
import 'package:taskati/core/widgets/custom_text_field.dart';
import 'package:taskati/core/widgets/main_button.dart';

class Addtasks extends StatelessWidget {
  const Addtasks({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.WhiteColor,
        elevation: 0,
        leading: Icon(Icons.arrow_back_ios_new, color: AppColors.PrimaryColor),
        title: Text(
          'Add Tasks',
          style: TextStyles.titleStyle(color: AppColors.PrimaryColor),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.WhiteColor,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Center(
            child: Container(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 10,
                children: [
                  Text('Title'),
                  CustomTextField(),
                  Text('Description'),
                  CustomTextField(),
                  Text('Date'),
                  CustomTextField(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('start Time'),
                          SizedBox(width: 150, child: CustomTextField()),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('End Time'),
                          SizedBox(width: 150, child: CustomTextField()),
                        ],
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Color'),
                      Row(
                        spacing: 10,
                        children: [
                          Container(
                            child: Icon(
                              Icons.done,
                              color: AppColors.WhiteColor,
                            ),
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.PrimaryColor,
                            ),
                          ),
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.SecondaryColor,
                            ),
                          ),
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.PinkColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 100),
                  MainButton(text: 'Done', onPressed: () {}),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
