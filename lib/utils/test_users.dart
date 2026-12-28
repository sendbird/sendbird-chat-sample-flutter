// Copyright (c) 2026 Sendbird, Inc. All rights reserved.

class TestUser {
  final String userId;
  final String nickname;

  const TestUser({required this.userId, required this.nickname});
}

const testUsers = [
  TestUser(userId: 'sample-alice', nickname: 'Sample Alice'),
  TestUser(userId: 'sample-bob', nickname: 'Sample Bob'),
];
