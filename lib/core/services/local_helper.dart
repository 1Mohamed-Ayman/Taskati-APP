import 'package:hive/hive.dart';
import 'package:taskati/core/models/task_model.dart';

class LocalHelper {
  // late >>> يعني بقولو ان المستخدم هيدخل قيمة بس استني شويا لحد ميدخلها از اضيف Null
  // an Object > يمكنني مناداته
  static late Box userBox;
  static late Box<TaskModel> taskBox;

  static String kName = 'name';
  static String kImage = 'image';
  static String kIsUploaded = 'isUploaded';

  // init >>> هيدخل قيمة للمستخدم , هيتم منادتها مرا واحدة فقط
  static init() async {
    Hive.registerAdapter(TaskModelAdapter());
    userBox = await Hive.openBox('userBox');
    taskBox = await Hive.openBox<TaskModel>('taskBox');
  }

  static putData(String key, dynamic value) async {
    await userBox.put(key, value);
  }

  static getData(String key) {
    return userBox.get(key);
  }

  static putTask(String key, TaskModel value) {
    taskBox.put(key, value);
  }

  static TaskModel? getTask(String key) {
    return taskBox.get(key);
  }

  static putUserData(String name, String image) {
    // save data to hive
    putData(LocalHelper.kName, name);
    putData(LocalHelper.kImage, image);
    putData(kIsUploaded, true);
  }
}
