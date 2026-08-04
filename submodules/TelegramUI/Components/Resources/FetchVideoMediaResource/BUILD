load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "FetchVideoMediaResource",
    module_name = "FetchVideoMediaResource",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/Postbox",
        "//submodules/SSignalKit/SSignalKit",
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/FlowgramCore",
        "//submodules/LegacyComponents",
        "//submodules/FFMpegBinding",
        "//submodules/LocalMediaResources",
        "//submodules/LegacyMediaPickerUI",
        "//submodules/FlowgramUI/Components/MediaEditor",
    ],
    visibility = [
        "//visibility:public",
    ],
)
