import 'package:flutter/material.dart';
import 'package:machine_coding_test/data/models/appdata_model.dart';
import 'package:machine_coding_test/presentation/chat_screen.dart';
import 'package:machine_coding_test/providers/app_provider.dart';
import 'package:provider/provider.dart';

class ListingChatsScreen extends StatelessWidget {
  const ListingChatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<AppProvider>(
        builder: (context, provider, child) {
          bool isLoading = provider.getIsLoading();

          if (isLoading) {
            return Center(child: CircularProgressIndicator());
          } else {
            AppDataModel appDataModel = provider.getAppData();
            List<Chat> chats = appDataModel.chats;
            return ListView.builder(
              itemCount: chats.length,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => ChatScreen(chatData: chats[index]),
                      ),
                    );
                  },
                  child: ListTile(title: Text(chats[index].title)),
                );
              },
            );
          }
        },
      ),
    );
  }
}
