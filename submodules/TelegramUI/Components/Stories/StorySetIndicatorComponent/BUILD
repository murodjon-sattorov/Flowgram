load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "StorySetIndicatorComponent",
    module_name = "StorySetIndicatorComponent",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/Display",
        "//submodules/ComponentFlow",
        "//submodules/FlowgramPresentationData",
        "//submodules/AvatarNode",
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/FlowgramCore",
        "//submodules/PhotoResources",
        "//submodules/AccountContext",
    ],
    visibility = [
        "//visibility:public",
    ],
)
