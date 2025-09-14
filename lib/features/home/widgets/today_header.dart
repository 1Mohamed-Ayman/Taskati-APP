import 'dart:io';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:taskati/core/constants/app_images.dart';
import 'package:taskati/core/constants/functions/navigation.dart';
import 'package:taskati/core/services/local_helper.dart';
import 'package:taskati/core/utils/colors.dart';
import 'package:taskati/core/utils/text_styles.dart';
import 'package:taskati/core/widgets/main_button.dart';
import 'package:taskati/features/addTasks/addTasks.dart';

class TodayHeader extends StatelessWidget {
  const TodayHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                DateFormat.yMMMMd().format(DateTime.now()),
                style: TextStyles.titleStyle(color: AppColors.PrimaryColor),
              ),

              Text('Today', style: TextStyles.titleStyle()),
            ],
          ),
        ),
        MainButton(
          width: 140,
          height: 40,
          text: '+ Add Task ',
          onPressed: () {
            pushTo(context, Addtasks());
          },
        ),
      ],
    );
  }
}
