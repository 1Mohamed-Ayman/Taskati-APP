import 'package:flutter/material.dart';
import 'package:taskati/core/constants/task_colors.dart';
import 'package:taskati/core/models/task_model.dart';
import 'package:taskati/core/utils/colors.dart';
import 'package:taskati/core/utils/text_styles.dart';

class TaskItem extends StatelessWidget {
  const TaskItem({super.key, required this.model});

  final TaskModel model;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: colors[model.color ?? 0],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        spacing: 8,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 5,
              children: [
                Text(
                  model.title ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyles.bodyStyle(color: AppColors.WhiteColor),
                ),
                Row(
                  spacing: 6,
                  children: [
                    Icon(
                      Icons.watch_later_outlined,
                      color: AppColors.WhiteColor,
                      size: 19,
                    ),
                    Text(
                      '${model.startTime} : ${model.endTime}',
                      style: TextStyles.smallStyle(color: AppColors.WhiteColor),
                    ),
                  ],
                ),
                Text(
                  (model.description?.isNotEmpty == true)
                      ? model.description!
                      : '--',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyles.bodyStyle(color: AppColors.WhiteColor),
                ),
              ],
            ),
          ),
          Container(width: 1, height: 60, color: AppColors.WhiteColor),
          RotatedBox(
            quarterTurns: 3,
            child: Text(
              model.isCompleted == true ? 'DONE' : 'TODO',
              style: TextStyles.smallStyle(
                color: AppColors.WhiteColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
