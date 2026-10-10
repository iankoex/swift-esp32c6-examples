import CESPIDF
import ESPCore

@_cdecl("app_main")
func app_main() {
    print("Hello from Swift on ESP32-C6 (IDF v6.1)!")
    let logger = Logger(label: "app")
    logger.info("some info")
}
