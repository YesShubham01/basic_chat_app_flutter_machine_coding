import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:machine_coding_test/data/models/appdata_model.dart';

abstract class GetDataRepo {
  Future<AppDataModel> getData();
}

class MockGetDataRepo extends GetDataRepo {
  @override
  Future<AppDataModel> getData() async {
    await Future.delayed(Duration(seconds: 2));
    // return here
    final jsonString = await rootBundle.loadString('assets/chats.json');
    final Map<String, dynamic> jsonMap = json.decode(jsonString);

    return AppDataModel.fromJson(jsonMap);
  }
}
