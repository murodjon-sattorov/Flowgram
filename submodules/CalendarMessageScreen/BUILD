load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "CalendarMessageScreen",
    module_name = "CalendarMessageScreen",
    srcs = glob([
		"Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/Display:Display",
        "//submodules/AsyncDisplayKit:AsyncDisplayKit",
        "//submodules/SSignalKit/SwiftSignalKit:SwiftSignalKit",
        "//submodules/ComponentFlow:ComponentFlow",
        "//submodules/FlowgramCore:FlowgramCore",
        "//submodules/AccountContext:AccountContext",
        "//submodules/FlowgramPresentationData:FlowgramPresentationData",
        "//submodules/PhotoResources:PhotoResources",
        "//submodules/DirectMediaImageCache:DirectMediaImageCache",
        "//submodules/FlowgramStringFormatting:FlowgramStringFormatting",
        "//submodules/TooltipUI:TooltipUI",
    ],
    visibility = [
        "//visibility:public",
    ],
)
