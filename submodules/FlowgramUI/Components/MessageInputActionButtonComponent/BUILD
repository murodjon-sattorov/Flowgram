load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "MessageInputActionButtonComponent",
    module_name = "MessageInputActionButtonComponent",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/Display",
        "//submodules/ComponentFlow",
        "//submodules/AppBundle",
        "//submodules/FlowgramUI/Components/ChatTextInputMediaRecordingButton",
        "//submodules/AccountContext",
        "//submodules/FlowgramPresentationData",
        "//submodules/ChatPresentationInterfaceState",
        "//submodules/FlowgramUI/Components/MoreHeaderButton",
        "//submodules/ContextUI",
        "//submodules/Components/ReactionButtonListComponent",
        "//submodules/FlowgramCore",
        "//submodules/FlowgramUI/Components/GlassBackgroundComponent",
    ],
    visibility = [
        "//visibility:public",
    ],
)
