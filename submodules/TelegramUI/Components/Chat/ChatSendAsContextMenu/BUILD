load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "ChatSendAsContextMenu",
    module_name = "ChatSendAsContextMenu",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/Display",
        "//submodules/AsyncDisplayKit",
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/FlowgramPresentationData",
        "//submodules/FlowgramCore",
        "//submodules/AppBundle",
        "//submodules/ContextUI",
        "//submodules/FlowgramStringFormatting",
        "//submodules/AvatarNode",
        "//submodules/AccountContext",
        "//submodules/UndoUI",
        "//submodules/FlowgramUI/Components/ContextControllerImpl",
    ],
    visibility = [
        "//visibility:public",
    ],
)
