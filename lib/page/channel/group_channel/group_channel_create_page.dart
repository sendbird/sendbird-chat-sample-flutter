// Copyright (c) 2023 Sendbird, Inc. All rights reserved.

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sendbird_chat_sample/component/widgets.dart';
import 'package:sendbird_chat_sample/utils/test_users.dart';
import 'package:sendbird_chat_sdk/sendbird_chat_sdk.dart';

class GroupChannelCreatePage extends StatefulWidget {
  const GroupChannelCreatePage({Key? key}) : super(key: key);

  @override
  State<GroupChannelCreatePage> createState() => _GroupChannelCreatePageState();
}

class _GroupChannelCreatePageState extends State<GroupChannelCreatePage> {
  final textEditingControllerForChannelName = TextEditingController();

  String title = 'Create GroupChannel';
  List<TestUser> userList = [];
  List<String> selectedUserIdList = [];

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  void _initialize() {
    userList = testUsers
        .where((user) => user.userId != SendbirdChat.currentUser!.userId)
        .toList();
  }

  @override
  void dispose() {
    textEditingControllerForChannelName.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Widgets.pageTitle(title),
        actions: [
          IconButton(
            icon: const Icon(Icons.done),
            onPressed: () async {
              await GroupChannel.createChannel(
                GroupChannelCreateParams()
                  ..name = textEditingControllerForChannelName.text
                  ..operatorUserIds = [SendbirdChat.currentUser!.userId]
                  ..userIds = [
                    SendbirdChat.currentUser!.userId,
                    ...selectedUserIdList,
                  ],
              );
              Get.back();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Widgets.textField(
                  textEditingControllerForChannelName, 'GroupChannel Name'),
            ),
          ),
          selectedUserIdList.isNotEmpty ? _selectedUserIdBox() : Container(),
          const Divider(height: 1),
          Expanded(child: userList.isNotEmpty ? _list() : Container()),
        ],
      ),
    );
  }

  Widget _selectedUserIdBox() {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SizedBox(
              width: double.maxFinite,
              child: Text(
                selectedUserIdList.toString(),
                textAlign: TextAlign.left,
                style: const TextStyle(fontSize: 12.0, color: Colors.green),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _list() {
    return ListView.builder(
      itemCount: userList.length,
      itemBuilder: (BuildContext context, int index) {
        final user = userList[index];

        return GestureDetector(
          child: Column(
            children: [
              ListTile(
                title: Text(user.userId),
                subtitle: Text(
                  user.nickname,
                  style: const TextStyle(fontSize: 12.0),
                ),
                tileColor: selectedUserIdList.any((e) => e == user.userId)
                    ? Colors.purple[100]
                    : null,
                onTap: () {
                  setState(() {
                    if (selectedUserIdList.contains(user.userId)) {
                      selectedUserIdList.remove(user.userId);
                    } else {
                      selectedUserIdList.add(user.userId);
                    }
                  });
                },
                leading: const Icon(Icons.account_circle, size: 40.0),
              ),
              const Divider(height: 1),
            ],
          ),
        );
      },
    );
  }
}
