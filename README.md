# [Sendbird](https://sendbird.com) Chat Sample for Flutter

[![Platform](https://img.shields.io/badge/platform-flutter-blue)](https://flutter.dev/)
[![Language](https://img.shields.io/badge/language-dart-blue)](https://dart.dev/)

## Introduction

This sample demonstrates how you can use the [Sendbird Chat SDK for Flutter](https://github.com/sendbird/sendbird-chat-sdk-flutter) in your own Flutter application.

## Requirements

The minimum requirements for the Chat SDK for Flutter are:
- Dart 2.19.0 or later
- Flutter 3.7.0 or later

## Sample page links

- [LoginPage](https://github.com/sendbird/sendbird-chat-sample-flutter/blob/master/lib/page/login_page.dart)
- [GroupChannelListPage](https://github.com/sendbird/sendbird-chat-sample-flutter/blob/master/lib/page/channel/group_channel/group_channel_list_page.dart)
- [GroupChannelPage](https://github.com/sendbird/sendbird-chat-sample-flutter/blob/master/lib/page/channel/group_channel/group_channel_page.dart)
- [OpenChannelListPage](https://github.com/sendbird/sendbird-chat-sample-flutter/blob/master/lib/page/channel/open_channel/open_channel_list_page.dart)
- [OpenChannelPage](https://github.com/sendbird/sendbird-chat-sample-flutter/blob/master/lib/page/channel/open_channel/open_channel_page.dart)
- [UserPage](https://github.com/sendbird/sendbird-chat-sample-flutter/blob/master/lib/page/user/user_page.dart)

## Setup

Set `yourAppId` in [lib/main.dart](https://github.com/sendbird/sendbird-chat-sample-flutter/blob/master/lib/main.dart) to your Sendbird application ID. To get the ID of your Sendbird application, sign in to the [Sendbird Dashboard](https://dashboard.sendbird.com), select the application, go to **Settings > Application > General**, and then check the Application ID.

### Allow the sample to connect

For security, new Sendbird applications turn off two things by default: logging in without an access token, and retrieving the user list. This sample needs both, so turn them on only in a **test application**.

In the [Sendbird Dashboard](https://dashboard.sendbird.com), select your application, go to **Settings > Application > Security**, and change:

1. **Access token permission**: select **Read & Write**, so the sample can log in with only a user ID.
2. **Access control list**: turn on **Allow retrieving user list**, so the sample can show users to invite.

Select **Save** in each section.

Or use the [Sendbird CLI](https://tools.docs.sendbird.com/readme/quickstart) 0.7.0 or later, which requires Node.js 22.23.4+ (22.x) or 24.22.1+ (24.x). In `sendbird setup`, select your **test application** and save it as the default, because the next commands change that application.

```bash
npm install -g @sendbird/cli@latest
sendbird setup
sendbird app auth-policy set --guest-user-policy 0 --yes
sendbird app sdk-acl set --allow-user-list-from-sdk true --yes
```

To turn them off again, run the last two commands with `--guest-user-policy 2` and `--allow-user-list-from-sdk false`.

A user who has been issued a token always needs it, so log in with a user ID that has none.

> **Warning**: With these settings, anyone who has your application ID can log in as any user who has no token, and can list your users. Don't use them in production. Select **Deny login**, turn off **Allow retrieving user list**, and authenticate users with a token.
