import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

void showError(String e) => Get.defaultDialog(title: 'Ошибка', content: Text(e));
