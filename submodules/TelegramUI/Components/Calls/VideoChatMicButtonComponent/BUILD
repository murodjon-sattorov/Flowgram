load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "VideoChatMicButtonComponent",
    module_name = "VideoChatMicButtonComponent",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/Display",
        "//submodules/ComponentFlow",
        "//submodules/Components/MultilineTextComponent",
        "//submodules/FlowgramPresentationData",
        "//submodules/FlowgramUI/Components/LottieComponent",
        "//submodules/FlowgramUI/Components/Calls/VoiceChatActionButton",
        "//submodules/FlowgramUI/Components/Calls/CallScreen",
        "//submodules/MetalEngine",
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/AccountContext",
        "//submodules/RadialStatusNode",
        "//submodules/FlowgramUI/Components/GlassBackgroundComponent",
        "//submodules/FlowgramCore",
    ],
    visibility = [
        "//visibility:public",
    ],
)
