import CESPIDF
import ESPBindings
import ESPCore

@_cdecl("app_main")
func app_main() {
    print("Hello from Swift on ESP32-C6 (IDF v6.1)!")

    do {
        try Nvs.initialize()
        var store = try Nvs.open("app")
        try store.set("boots", to: store.int32("boots") ?? 0 + 1)
        try store.commit()
        if let boots = store.int32("boots") {
            EspLog.info("app", "boot count: \(boots)")
        }
    } catch let e as EspError {
        print("nvs error: \(e.name)")
    } catch {
        print("nvs error")
    }

    let logger = Logger(label: "app")
    logger.info("some info")
}
