import ESPBindings
import ESPCore
import ESPShims

@_cdecl("app_main")
func app_main() {
    let logger = Logger(label: "app")

    do {
        try Nvs.initialize()
        var store = try Nvs.open("app")
        let boots = (store.int32("boots") ?? 0) + 1
        try store.set("boots", to: boots)
        try store.commit()
        logger.info("boot count: \(boots)")
    } catch let error as EspError {
        logger.error("nvs error: \(error.name)")
    } catch {
        logger.error("nvs error")
    }

    while true {
        ESP.delay(milliseconds: 1000)
    }
}
