load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "AdUI",
    module_name = "AdUI",
    srcs = glob([
		"Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/SSignalKit/SwiftSignalKit:SwiftSignalKit",
        "//submodules/AsyncDisplayKit:AsyncDisplayKit",
        "//submodules/Display:Display",
        "//submodules/FlowgramCore:FlowgramCore",
        "//submodules/FlowgramPresentationData:FlowgramPresentationData",
        "//submodules/FlowgramUIPreferences:FlowgramUIPreferences",
        "//submodules/AccountContext:AccountContext",
        "//submodules/Markdown",
    ],
    visibility = [
        "//visibility:public",
    ],
)
