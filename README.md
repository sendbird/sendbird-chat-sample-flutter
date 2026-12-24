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

The sample comes with the ID of a shared sample application in `yourAppId`. To try messaging with it, log in as `sample-alice` on one device and `sample-bob` on another, and leave **Access token** empty. Use test data only, because other people can access these users and their messages.

To use your own Sendbird application, set `yourAppId` in [lib/main.dart](https://github.com/sendbird/sendbird-chat-sample-flutter/blob/master/lib/main.dart) to your Sendbird application ID. To get the ID of your Sendbird application, sign in to the [Sendbird Dashboard](https://dashboard.sendbird.com), select the application, go to **Settings > Application > General**, and then check the Application ID.

### Create test users and access tokens

The sample logs in with a user ID and an access token. New Sendbird applications require an access token by default (**Settings > Application > Security > Access token permission > Deny login**), so keep that setting and create two test users with an access token in a **test application**.

Use the [Sendbird CLI](https://tools.docs.sendbird.com/readme/quickstart) 0.7.0 or later, which requires Node.js 22.23.4+ (22.x) or 24.22.1+ (24.x). In `sendbird setup`, select the application you use for this sample and save it as the default.

```bash
npm install -g @sendbird/cli@latest
sendbird setup
sendbird chat user create --user-id sample-alice --nickname "Sample Alice" --profile-url "" --issue-access-token true --secret-output ~/sample-alice.json --yes
sendbird chat user create --user-id sample-bob --nickname "Sample Bob" --profile-url "" --issue-access-token true --secret-output ~/sample-bob.json --yes
```

Each command saves the user to a new file in your home directory. Open the file, and use the `access_token` value to log in. To chat between the two users, log in as the other user on a second device or emulator.

The group channel pages show the users in `testUsers` in [lib/utils/test_users.dart](https://github.com/sendbird/sendbird-chat-sample-flutter/blob/master/lib/utils/test_users.dart) when you create a channel or invite members. If you create users with other IDs, change `testUsers` to match.

To get a token for an existing user, run the following command. It replaces the user's current token. The output file must not exist yet, so use a new file name each time.

```bash
sendbird chat user token issue --id USER_ID --secret-output ~/USER_ID-token.json --yes
```

The sample saves the access token on the device after a successful login and logs in automatically when the app restarts. Logging out deletes it. The sample does this because it has no server. **In production, get user tokens from your own server**, and don't put an access token in source code or in other files in the project.

If you leave **Access token** empty, the sample logs in with only the user ID, or with the saved access token if the user ID is the one saved on the device. Logging in with only the user ID works only in an application that allows logging in without a token.
