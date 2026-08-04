load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "ChatHistorySearchContainerNode",
    module_name = "ChatHistorySearchContainerNode",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/AsyncDisplayKit",
        "//submodules/Display",
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/FlowgramCore",
        "//submodules/FlowgramPresentationData",
        "//submodules/MergeLists",
        "//submodules/AccountContext",
        "//submodules/SearchUI",
        "//submodules/FlowgramUIPreferences",
        "//submodules/ListMessageItem",
        "//submodules/FlowgramUI/Components/ChatControllerInteraction",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageItemView",
    ],
    visibility = [
        "//visibility:public",
    ],
)
