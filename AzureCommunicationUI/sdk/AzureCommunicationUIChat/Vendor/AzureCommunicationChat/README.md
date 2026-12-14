# AzureCommunicationChat (vendored)

Copy of the [Azure Communication Chat SDK for iOS](https://github.com/Azure/SwiftPM-AzureCommunicationChat) **1.3.7**
(tag `1.3.7`, commit `f368c89f007aeffebb860decdd5dd1269587e19f`), used only by `AzureCommunicationUIChat`.
The upstream repository is archived and the Chat SDK is deprecated.

Why vendored: the upstream package declares iOS 13 but resolves `AzureCommunicationCommon` 1.3.8 or later, which the
Calling SDK 3.x requires and which declares iOS 15. Xcode 26 rejects a package product that requires a newer platform
than its dependent, so Chat could not be built in the same package graph as Calling. This copy declares iOS 15.

`Source` is copied unchanged from upstream (without `Source/Supporting Files`). Licensed under the MIT License, see the
headers of the source files.
