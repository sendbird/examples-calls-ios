# Examples for Sendbird Calls
![Platform](https://img.shields.io/badge/platform-iOS-orange.svg)
![Languages](https://img.shields.io/badge/language-Swift-orange.svg)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://github.com/sendbird/quickstart-calls-ios/blob/develop/LICENSE.md)

## Introduction

Sendbird Calls SDK for iOS is used to initialize, configure, and build voice and video calling functionality into your iOS client app. 
In this repository, you will find multiple sample apps that implement various features of the Calls SDK into an iOS app.

In the `SendBirdCallsExample` Xcode Workspace, you will find multiple Xcode Projects that each provide quick implementation of a feature in Calls SDK.

> Find out more about Sendbird Calls for iOS on [Calls for iOS doc](https://sendbird.com/docs/calls/v1/ios/getting-started/about-calls-sdk). If you need any help in resolving any issues or have questions, visit [our community](https://community.sendbird.com).

<br />

### Before getting started

To run the example apps, you must install `SendBirdCalls` sdk by running the following command on your terminal window.
```bash
$ pod install
```

> For more information about requirements, refer to the [Calls QuickStart repository](https://github.com/sendbird/quickstart-calls-ios#before-getting-started).

### Receiving a DirectCall
In order to receive an incoming DirectCall, you must implement either Remote Notifications or VoIP Notifications.

Examples in this repository use basic Remote Notifications to receive an incoming call. For a DirectCall example app using VoIP Notifications, please refer to our [QuickStart sample](https://github.com/sendbird/quickstart-calls-ios).


## Configure your application

Create or select a Calls-enabled test application in the [Sendbird Dashboard](https://dashboard.sendbird.com). Set `appId` in the example's `AppDelegate.swift` or `SwiftUIBasicApp.swift` to its App ID.

You don't need to change any security setting. Keep **Access token permission** on **Deny login**, which is the default for new applications. The sample signs in with an access token.

### 1. Create two test users

Create `sample-alice` and `sample-bob` with an access token each, in one of these ways. An access token works like a password: keep it out of your code, Git, and chats.

**Sendbird Dashboard** — Select your application in the [Sendbird Dashboard](https://dashboard.sendbird.com), go to **Users**, and click **Create user+**. Enter the user ID and a nickname, select **Issue access token**, and click **Create**. Copy the access token of each user.

**Claude Code or Codex** — With the [Sendbird Client Plugin](https://tools.docs.sendbird.com/plugins/client) and the Sendbird CLI plugin installed, ask:

```text
In test app `YOUR_APP_ID`, create `sample-alice` and `sample-bob`. For existing users, ask before issuing new tokens. Save each access token to a separate private file outside this repository and tell me the paths. Keep tokens out of chat and Git. Leave the code and app settings unchanged.
```

**Sendbird CLI** — Use a verified Sendbird account and [Sendbird CLI](https://tools.docs.sendbird.com/readme/quickstart) 0.7.0 or later. CLI 0.7.0 requires Node.js 22.23.4+ (22.x) or 24.22.1+ (24.x).

```sh
npm install -g @sendbird/cli@latest
sendbird login
sendbird org list
sendbird app list
```

Replace `YOUR_ORG_ID` and `YOUR_APP_ID` with the IDs from the lists, and run both commands. Each one saves the new user, including the access token, to a new private file.

```sh
sendbird chat user create --org-id YOUR_ORG_ID --app-id YOUR_APP_ID --user-id sample-alice --nickname sample-alice --issue-access-token true --secret-output ~/sample-alice.json --yes
sendbird chat user create --org-id YOUR_ORG_ID --app-id YOUR_APP_ID --user-id sample-bob --nickname sample-bob --issue-access-token true --secret-output ~/sample-bob.json --yes
```

The token is the `access_token` value in each file. Delete the files when you finish testing.

### 2. Sign in

Sign in as `sample-alice` with its token on one simulator or device, and as `sample-bob` with its token on another. Then call the other user ID. The examples don't store the token, so enter it again after you restart the app.

### In production

Your app gets the access token from your own server. The server checks who the user is and issues the token with the [Platform API](https://sendbird.com/docs/chat/platform-api/v3/user/creating-users/create-a-user). Never put a Platform API token in the app.

### If something doesn't work

- **Sign-in fails**: Check that the access token belongs to that user ID and that both are from the application whose App ID you use. A user ID without a token can't sign in while **Access token permission** is **Deny login**.
- **The CLI can't save the token**: `--secret-output` writes only to a new file. Use a path that doesn't exist yet.

## Samples

### [BaseSample](https://github.com/sendbird/examples-calls-ios/tree/main/BaseSample)
`BaseSample` project contains simple implementation of making and receiving a DirectCall. 

### [ScreenCapture Example](https://github.com/sendbird/examples-calls-ios/tree/main/ScreenCapture)
`ScreenCapture` project contains implementation of capturing local and remote video view while making a DirectCall. 

### [ScreenRecording Example](https://github.com/sendbird/examples-calls-ios/tree/main/ScreenRecord)
`ScreenRecording` project contains implementation of recording local and remote user's video and audio while making a DirectCall. 

### [ScreenShare Example](https://github.com/sendbird/examples-calls-ios/tree/main/ScreenShare)
`ScreenShare` project contains implementation of sharing local screen with the remote user while making a DirectCall. This sample uses Apple's `ReplayKit` to capture and share the app's screen.  

### [LocalViewControl Example](https://github.com/sendbird/examples-calls-ios/tree/main/LocalViewControl)
`LocalViewControl` project contains implementation of switching camera device and mirroring local videoView while making a DirectCall.   

### [Sound Effect Example](https://github.com/sendbird/examples-calls-ios/tree/main/SoundEffect)
`SoundEffect` project contains implementation of configuring different sound effects for Direct Call. 

### [Media Control Example](https://github.com/sendbird/examples-calls-ios/tree/main/MediaControl)
`MediaControl` project contains implementation of toggling audio / video status while making a DirectCall. 

### [Call History Example](https://github.com/sendbird/examples-calls-ios/tree/main/CallHistory)
`CallHistory` project contains implementation of querying and displaying call history using DirectCallLogListQuery. 

### [VoIP Notification Example](https://github.com/sendbird/examples-calls-ios/tree/main/VoIPNotifications)
`VoIPNotifications` project contains implementation of integrating Apple's CallKit with SendBirdCalls.

### [Auto Answer Example](https://github.com/sendbird/examples-calls-ios/tree/main/AutoAnswer)
`AutoAnswer` project contains implementation of automatically handling incoming Direct Calls.

### [Hold And Resume Example](https://github.com/sendbird/examples-calls-ios/tree/main/HoldAndResume)
`HoldAndResume` project contains implementation of holding and resuming multiple Direct Calls.
