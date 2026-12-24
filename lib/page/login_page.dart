// Copyright (c) 2023 Sendbird, Inc. All rights reserved.

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:sendbird_chat_sample/component/widgets.dart';
import 'package:sendbird_chat_sample/main.dart';
import 'package:sendbird_chat_sample/notifications/push_manager.dart';
import 'package:sendbird_chat_sample/utils/app_prefs.dart';
import 'package:sendbird_chat_sample/utils/user_prefs.dart';
import 'package:sendbird_chat_sdk/sendbird_chat_sdk.dart';
import 'package:sendbird_chat_widget/sendbird_chat_widget.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final textEditingControllerForUserId = TextEditingController();
  final textEditingControllerForAccessToken = TextEditingController();

  bool isAutoLoggingIn = true;
  bool useCollectionCaching = AppPrefs.defaultUseCollectionCaching;
  bool isLoggingIn = false;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {
    PushManager.removeBadge();

    final loginUserId = await UserPrefs.getLoginUserId();
    final loginAccessToken = await UserPrefs.getLoginAccessToken();
    final useCaching = AppPrefs().getUseCollectionCaching();
    if (!mounted) return;

    setState(() => useCollectionCaching = useCaching);

    bool isLoggedIn = false;
    try {
      if (loginUserId != null) {
        textEditingControllerForUserId.text = loginUserId;
        isLoggedIn = await _login(
          loginUserId,
          loginAccessToken ?? '',
          isAutoLogin: true,
        );
      }
    } finally {
      if (!isLoggedIn && mounted) {
        setState(() => isAutoLoggingIn = false);
      }
    }
  }

  bool _isRefusedToken(Object error) {
    return error is InvalidAccessTokenException ||
        error is AccessTokenRevokedException;
  }

  Future<bool> _login(
    String userId,
    String accessToken, {
    bool isAutoLogin = false,
  }) async {
    if (isLoggingIn) return false;

    setState(() {
      isLoggingIn = true;
      errorMessage = null;
    });

    try {
      final isGranted = await PushManager.requestPermission();
      if (!isGranted) {
        Fluttertoast.showToast(
          msg: 'The permission was not granted regarding push notifications.',
          gravity: ToastGravity.CENTER,
          toastLength: Toast.LENGTH_LONG,
        );
        return false;
      }

      if (accessToken.isEmpty && userId == await UserPrefs.getLoginUserId()) {
        accessToken = await UserPrefs.getLoginAccessToken() ?? '';
      }

      try {
        await SendbirdChat.init(
          appId: yourAppId,
          options: SendbirdChatOptions(
            useCollectionCaching: useCollectionCaching,
          ),
        );

        await SendbirdChat.connect(
          userId,
          accessToken: accessToken.isEmpty ? null : accessToken,
        );
      } catch (e) {
        debugPrint('[Login][Error] ${e.toString()}');
        if (isAutoLogin && _isRefusedToken(e)) {
          await UserPrefs.removeLoginUserId();
          await UserPrefs.removeLoginAccessToken();
        }
        if (mounted) {
          setState(() {
            errorMessage =
                'Login failed. Check the application ID, user ID, and access token.';
          });
        }
        return false;
      }

      textEditingControllerForAccessToken.clear();

      await UserPrefs.setLoginUserId();
      await UserPrefs.setLoginAccessToken(accessToken);
      if (SendbirdChat.getPendingPushToken() != null) {
        await PushManager.registerPushToken();
      }
      await SendbirdChatWidget.cacheNotificationInfo();

      if ((await PushManager.checkPushNotification()) == false) {
        Get.offAndToNamed('/main');
      }
      return true;
    } finally {
      if (mounted) {
        setState(() => isLoggingIn = false);
      }
    }
  }

  @override
  void dispose() {
    textEditingControllerForUserId.dispose();
    textEditingControllerForAccessToken.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
                child: Widgets.pageTitle('Sendbird Chat Sample for Flutter')),
            const Text('v$sampleVersion', style: TextStyle(fontSize: 12.0)),
          ],
        ),
        actions: const [],
      ),
      body: isAutoLoggingIn ? Container() : _loginBox(),
    );
  }

  Widget _loginBox() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Widgets.textField(textEditingControllerForUserId, 'User ID'),
          const SizedBox(height: 8.0),
          Widgets.textField(
            textEditingControllerForAccessToken,
            'Access token',
            obscureText: true,
          ),
          const SizedBox(height: 8.0),
          SizedBox(
            width: double.maxFinite,
            child: ElevatedButton(
              onPressed: isLoggingIn
                  ? null
                  : () {
                      final userId =
                          textEditingControllerForUserId.value.text.trim();
                      final accessToken =
                          textEditingControllerForAccessToken.value.text.trim();
                      if (userId.isEmpty) return;
                      _login(userId, accessToken);
                    },
              child: const Text('Login'),
            ),
          ),
          if (errorMessage != null)
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Text(
                errorMessage!,
                style: const TextStyle(color: Colors.red),
              ),
            ),
          if (!kIsWeb) const SizedBox(width: 8.0),
          if (!kIsWeb)
            Row(
              children: [
                Checkbox(
                  value: useCollectionCaching,
                  onChanged: (value) async {
                    if (value != null) {
                      if (await AppPrefs().setUseCollectionCaching(value)) {
                        setState(() => useCollectionCaching = value);
                      }
                    }
                  },
                ),
                const Expanded(
                  child: Text('useCollectionCaching'),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
