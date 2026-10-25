# 09_spm_template

A minimal ESP32-C6 firmware app built with the swift-esp SDK bundle and
integrated into an ESP-IDF project via SwiftPM.

The app initializes the non-volatile storage (NVS) partition, opens a store
named `app`, increments a `boots` counter, and logs the result. The counter
persists across resets.

## Dependencies

This example uses a local checkout of the `swift-esp` SDK:

```swift
.package(name: "swift-esp", path: "../../../swift-esp")
```

## Build

From this directory:

```sh
rm -rf build .build sdkconfig
eim run "idf.py set-target esp32c6" v6.1
eim run "idf.py build" v6.1
```

## Flash and monitor

```sh
eim run "idf.py flash monitor" v6.1
```

## Expected output

On the first boot the logged counter is `1`:

```
I (1234) app: boot count: 1
```

After a reset the counter increments:

```
I (1234) app: boot count: 2
```
