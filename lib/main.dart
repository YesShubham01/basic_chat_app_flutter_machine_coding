import 'package:flutter/material.dart';
import 'package:machine_coding_test/data/data_source/get_data_repo.dart';
import 'package:machine_coding_test/presentation/listing_chats_screen.dart';
import 'package:machine_coding_test/providers/app_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    GetDataRepo getDataRepo = MockGetDataRepo();
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AppProvider>(
          create: (_) => AppProvider(getDataRepo: getDataRepo),
        ),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: const ListingChatsScreen(),
      ),
    );
  }
}
