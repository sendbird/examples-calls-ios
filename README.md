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


## Configure guest login

Create or select a Calls-enabled test application in the [Sendbird Dashboard](https://dashboard.sendbird.com). Set `appId` in the example’s `AppDelegate.swift` or `SwiftUIBasicApp.swift`. Examples such as BaseSample sign in with only a user ID. If your example accepts an access token and you provide one, skip this section.

**Guest login is off by default for new Sendbird applications.** Enable it only for a test application when signing in without a token. Never enable it in production for this sample.

| Setting | Default | For sign-in without a token |
| --- | --- | --- |
| Access token permission | Deny login | Read & Write |

Use a test user ID that has never been issued an access or session token. Users who have been issued a token still need one to sign in.

### Option 1. Use the Sendbird CLI

Use a verified Sendbird account and [Sendbird CLI](https://tools.docs.sendbird.com/readme/quickstart) 0.7.0 or later. CLI 0.7.0 requires Node.js 22.23.4+ (22.x) or 24.22.1+ (24.x).

```sh
npm install -g @sendbird/cli@latest
sendbird login
sendbird org list
sendbird app list
```

Replace `YOUR_ORG_ID` and `YOUR_APP_ID` below with your organization ID and the same test App ID you used in the sample. Check both IDs before running any command. If an AI assistant is helping, it should explain which settings it needs to change and ask for your approval first.

To preview the change, replace `--yes` with `--dry-run`.

```sh
sendbird app auth-policy set --org-id YOUR_ORG_ID --app-id YOUR_APP_ID --guest-user-policy 0 --yes
```

### Option 2. Use the Sendbird Dashboard

Select your test application in the [Sendbird Dashboard](https://dashboard.sendbird.com) and go to **Settings > Application > Security**. Under **Access token permission**, select **Read & Write** and click **Save**.

### After testing

Restore the previous access token permission. To return to the default, select **Deny login** and click **Save**, or run this command for the same test application.

```sh
sendbird app auth-policy set --org-id YOUR_ORG_ID --app-id YOUR_APP_ID --guest-user-policy 2 --yes
```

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
