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


## Build with Claude Code or Codex

The [Sendbird Client Plugin](https://tools.docs.sendbird.com/plugins/client) is Sendbird's official plugin for Claude Code and Codex. It adds Sendbird Chat, UIKit, and Calls (1-to-1 voice and video calls) to iOS, Android, React, and React Native apps, writing code from Sendbird documentation and the Sendbird SDK installed in your project. Its source is at [sendbird/sendbird-client-plugin](https://github.com/sendbird/sendbird-client-plugin).

The [Sendbird CLI plugin](https://tools.docs.sendbird.com/plugins/cli) signs you in to Sendbird and manages your apps, users, and channels, and the Client Plugin can take the App ID from the app you choose there. The CLI plugin needs Node.js 22.23.4 or a later 22.x release, or 24.22.1 or a later 24.x release, and its setup installs the Sendbird CLI with npm if it is missing.

In Claude Code:

```bash
claude plugin marketplace add sendbird/sendbird-plugins
claude plugin install sendbird-client@sendbird
claude plugin install sendbird-cli@sendbird
```

Open this sample's folder in a new session and run `/sendbird-cli:sendbird-setup` to sign in and choose your app. Then ask for a feature, for example "make incoming calls ring when the app is in the background".

In Codex:

```bash
codex plugin marketplace add sendbird/sendbird-plugins
codex plugin add sendbird-client@sendbird
codex plugin add sendbird-cli@sendbird
```

Start a new session. When Codex shows **Hooks need review**, choose **Review hooks**, check what each hook runs, and press `t` to trust them. Then call `$sendbird-cli:sendbird-setup` in this sample's folder to sign in and choose your app, and ask for a feature, for example "make incoming calls ring when the app is in the background".

The Client Plugin runs local shell scripts as hooks. Review [What runs on your machine](https://github.com/sendbird/sendbird-client-plugin#what-runs-on-your-machine) before installing.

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
