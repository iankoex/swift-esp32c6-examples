# Minimal ESP-IDF glue for the SwiftPM app built with the swift-esp SDK bundle.
# The Swift code lives in this directory's Package.swift; everything else
# (freertos, wifi, drivers, linking) is stock ESP-IDF.
#
#   . ~/esp/esp-idf/export.sh
#   idf.py set-target esp32c6
#   idf.py build flash monitor

idf_component_register(
    SRCS /dev/null           # no C sources; everything comes from the Swift package
    PRIV_INCLUDE_DIRS "."
)

if(NOT EXISTS "${COMPONENT_DIR}/Package.swift")
    message(FATAL_ERROR "Package.swift not found in ${COMPONENT_DIR}")
endif()

idf_build_get_property(arch IDF_TARGET_ARCH)
if("${arch}" STREQUAL "xtensa")
    idf_build_get_property(target IDF_TARGET)
    message(FATAL_ERROR "Swift SDK bundles only support RISC-V targets; '${target}' is Xtensa")
endif()

find_program(SWIFT_EXECUTABLE swift
    PATHS ~/Library/Developer/toolchains/swift-latest.xctoolchain/usr/bin
    NO_DEFAULT_PATH)
if(NOT SWIFT_EXECUTABLE)
    message(FATAL_ERROR "swift.org toolchain not found; install it or adjust PATHS above")
endif()
get_filename_component(SWIFT_BIN "${SWIFT_EXECUTABLE}" DIRECTORY)

set(SWIFT_SDK_ID "esp32c6.swift-sdk")
set(SWIFT_PACKAGE_DIR "${COMPONENT_DIR}")
set(SWIFT_ARCHIVE "${SWIFT_PACKAGE_DIR}/.build/riscv32-none-none-eabi/release/libApp.a")

add_custom_target(swift-build
    COMMAND rm -f "${SWIFT_ARCHIVE}"
    COMMAND "${SWIFT_BIN}/swift" build
        --package-path "${SWIFT_PACKAGE_DIR}"
        --configuration release
        --swift-sdk "${SWIFT_SDK_ID}"
        --build-system native
    BYPRODUCTS "${SWIFT_ARCHIVE}"
)

# Embedded Swift builds stamp a modhash section that trips idf.py's
# post-processing; strip it.
add_custom_command(
    TARGET swift-build POST_BUILD
    COMMAND "${SWIFT_BIN}/llvm-objcopy" --remove-section .swift_modhash "${SWIFT_ARCHIVE}"
)

add_dependencies(${COMPONENT_LIB} swift-build)
target_link_libraries(${COMPONENT_LIB} "${SWIFT_ARCHIVE}")
