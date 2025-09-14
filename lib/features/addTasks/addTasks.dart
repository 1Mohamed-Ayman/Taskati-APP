import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:taskati/core/constants/functions/navigation.dart';
import 'package:taskati/core/constants/task_colors.dart';
import 'package:taskati/core/models/task_model.dart';
import 'package:taskati/core/services/local_helper.dart';
import 'package:taskati/core/utils/colors.dart';
import 'package:taskati/core/utils/text_styles.dart';
import 'package:taskati/core/widgets/custom_text_field.dart';
import 'package:taskati/core/widgets/main_button.dart';
import 'package:taskati/features/home/page/home_screen.dart';

class Addtasks extends StatefulWidget {
  const Addtasks({super.key});

  @override
  State<Addtasks> createState() => _AddtasksState();
}

class _AddtasksState extends State<Addtasks> {
  var titleController = TextEditingController();
  var descriptionController = TextEditingController();
  var dateController = TextEditingController(
    text: DateFormat('yyyy-MM-dd').format(DateTime.now()),
  );
  var startTimeController = TextEditingController(
    text: DateFormat('hh:mm a').format(DateTime.now()),
  );
  var endTimeController = TextEditingController(
    text: DateFormat('hh:mm a').format(DateTime.now()),
  );

  var formKey = GlobalKey<FormState>();

  int currentIndex = 0;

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
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 21),
          child: MainButton(
            text: 'Create Task',
            onPressed: () async {
              if (formKey.currentState!.validate()) {
                String id =
                    DateTime.now().millisecondsSinceEpoch.toString() +
                    titleController.text;
                await LocalHelper.putTask(
                  id,
                  TaskModel(
                    id: id,
                    title: titleController.text,
                    description: descriptionController.text,
                    date: dateController.text,
                    startTime: startTimeController.text,
                    endTime: endTimeController.text,
                    color: currentIndex,
                    isCompleted: false,
                  ),
                );
                pushAndRemoveUntil(context, HomeScreen());
              }
            },
          ),
        ),
      ),
      body: _addTaskBody(),
    );
  }

  SingleChildScrollView _addTaskBody() {
    return SingleChildScrollView(
      child: Form(
        key: formKey,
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
                  Text('Title', style: TextStyles.titleStyle()),

                  CustomTextField(
                    controller: titleController,
                    hint: 'Enter Task Title',
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please Enter Task Title';
                      }
                      return null;
                    },
                  ),

                  Text('Description (Optional)', style: TextStyles.bodyStyle()),

                  CustomTextField(
                    controller: descriptionController,
                    hint: 'Enter Task Description',
                    maxLines: 3,
                  ),

                  _DateField(),

                  TimeFields(),

                  Row(
                    spacing: 6,
                    children: List.generate(3, (index) {
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            currentIndex = index;
                          });
                        },
                        child: CircleAvatar(
                          backgroundColor: colors[index],
                          child: currentIndex == index
                              ? Icon(Icons.check, color: AppColors.WhiteColor)
                              : null,
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Column _DateField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Date', style: TextStyles.bodyStyle()),
        Gap(6),
        CustomTextField(
          controller: dateController,
          readOnly: true,
          onTap: () async {
            var selctedDate = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime(2023),
              lastDate: DateTime(2050),
            );
            // عشان تبان قيمتك في مكان الكتابة
            if (selctedDate != null) {
              dateController.text = DateFormat(
                'yyyy-MM-dd',
              ).format(selctedDate);
            }
          },
          suffixIcon: Icon(
            Icons.calendar_month_rounded,
            color: AppColors.PrimaryColor,
          ),
          hint: 'Enter Task Date',
        ),
      ],
    );
  }

  Row TimeFields() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Start Time', style: TextStyles.bodyStyle()),
              Gap(6),
              CustomTextField(
                controller: startTimeController,
                readOnly: true,
                onTap: () async {
                  var selctedTime = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.now(),
                  );
                  // عشان تبان قيمتك في مكان الوقت
                  if (selctedTime != null) {
                    startTimeController.text = selctedTime.format(context);
                  }
                },
                suffixIcon: Icon(
                  Icons.watch_later_outlined,
                  color: AppColors.PrimaryColor,
                ),
                hint: 'Enter Task Date',
              ),
            ],
          ),
        ),
        Gap(10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('End Time', style: TextStyles.bodyStyle()),
              Gap(6),
              CustomTextField(
                controller: endTimeController,
                readOnly: true,
                onTap: () async {
                  var selctedTime = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.now(),
                  );
                  // عشان تبان قيمتك في مكان الوقت
                  if (selctedTime != null) {
                    endTimeController.text = selctedTime.format(context);
                  }
                },
                suffixIcon: Icon(
                  Icons.watch_later_outlined,
                  color: AppColors.PrimaryColor,
                ),
                hint: 'Enter Task Date',
              ),
            ],
          ),
        ),
      ],
    );
  }
}
