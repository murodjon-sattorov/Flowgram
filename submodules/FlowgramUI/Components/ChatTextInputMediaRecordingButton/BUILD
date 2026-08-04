load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "ChatTextInputMediaRecordingButton",
    module_name = "ChatTextInputMediaRecordingButton",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/Display",
        "//submodules/AsyncDisplayKit",
        "//submodules/FlowgramCore",
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/FlowgramPresentationData",
        "//submodules/LegacyComponents",
        "//submodules/AccountContext",
        "//submodules/ChatInterfaceState",
        "//submodules/AudioBlob",
        "//submodules/ChatPresentationInterfaceState",
        "//submodules/ComponentFlow",
        "//submodules/Components/LottieAnimationComponent",
        "//submodules/FlowgramUI/Components/LottieComponent",
        "//submodules/FlowgramUI/Components/LegacyInstantVideoController",
        "//submodules/FlowgramUI/Components/GlassBackgroundComponent",
        "//submodules/Components/ComponentDisplayAdapters",
    ],
    visibility = [
        "//visibility:public",
    ],
)
