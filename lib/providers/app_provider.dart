import 'package:flutter/material.dart';
import 'package:machine_coding_test/data/data_source/get_data_repo.dart';
import 'package:machine_coding_test/data/models/appdata_model.dart';

class AppProvider extends ChangeNotifier {
  GetDataRepo getDataRepo;
  AppProvider({required this.getDataRepo}) {
    fetchData();
  }

  // variable
  bool _isLoading = false;
  AppDataModel? _appData;

  // getters
  getIsLoading() => _isLoading;
  getAppData() => _appData;

  // fetch
  fetchData() async {
    _isLoading = true;
    AppDataModel data = await getDataRepo.getData();
    _isLoading = false;
    _appData = data;
    notifyListeners();
  }
}
