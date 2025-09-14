import 'package:date_picker_timeline/date_picker_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:intl/intl.dart';
import 'package:taskati/core/models/task_model.dart';
import 'package:taskati/core/services/local_helper.dart';
import 'package:taskati/core/utils/colors.dart';
import 'package:taskati/features/home/widgets/task_item.dart';

class TaskListBuilder extends StatefulWidget {
  const TaskListBuilder({super.key});

  @override
  State<TaskListBuilder> createState() => _TaskListBuilderState();
}

class _TaskListBuilderState extends State<TaskListBuilder> {
  String selectedDate = DateFormat('yyyy-MM-dd').format(DateTime.now());
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          DatePicker(
            DateTime.now(),
            width: 70,
            height: 100,
            initialSelectedDate: DateTime.now(),
            selectionColor: AppColors.PrimaryColor,
            selectedTextColor: AppColors.WhiteColor,
            onDateChange: (date) {
              setState(() {
                selectedDate = DateFormat('yyyy-MM-dd').format(date);
              });
            },
          ),
          Gap(15),
          Expanded(
            child: ValueListenableBuilder(
              valueListenable: LocalHelper.taskBox.listenable(),
              builder: (context, box, child) {
                List<TaskModel> tasks = [];
                for (var task in box.values) {
                  if (task.date == selectedDate) {
                    tasks.add(task);
                  }
                }
                return ListView.separated(
                  itemBuilder: (context, index) {
                    return TaskItem(model: tasks[index]);
                  },
                  itemCount: tasks.length,
                  separatorBuilder: (context, index) {
                    return Gap(10);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
