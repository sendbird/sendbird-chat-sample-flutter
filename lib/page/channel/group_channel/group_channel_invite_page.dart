// Copyright (c) 2023 Sendbird, Inc. All rights reserved.

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sendbird_chat_sample/component/widgets.dart';
import 'package:sendbird_chat_sample/utils/test_users.dart';
import 'package:sendbird_chat_sdk/sendbird_chat_sdk.dart';

class GroupChannelInvitePage extends StatefulWidget {
  const GroupChannelInvitePage({Key? key}) : super(key: key);

  @override
  State<GroupChannelInvitePage> createState() => _GroupChannelInvitePageState();
}

class _GroupChannelInvitePageState extends State<GroupChannelInvitePage> {
  final channelUrl = Get.parameters['channel_url']!;

  String title = 'Invite Members';
  List<TestUser> userList = [];
  List<String> selectedUserIdList = [];

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  void _initialize() {
    GroupChannel.getChannel(channelUrl).then((groupChannel) {
      if (!mounted) return;

      final memberIds = groupChannel.members.map((member) => member.userId);
      setState(() {
        userList = testUsers
            .where((user) => !memberIds.contains(user.userId))
            .toList();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Widgets.pageTitle(title),
        actions: [
          if (selectedUserIdList.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.done),
              onPressed: () async {
                final groupChannel = await GroupChannel.getChannel(channelUrl);
                await groupChannel.invite(selectedUserIdList);
                Get.back();
              },
            ),
        ],
      ),
      body: Column(
        children: [
          selectedUserIdList.isNotEmpty ? _selectedUserIdBox() : Container(),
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
          const Divider(height: 1),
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
