load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "CountrySelectionUI",
    module_name = "CountrySelectionUI",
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
        "//submodules/FlowgramStringFormatting:FlowgramStringFormatting",
        "//submodules/SearchBarNode:SearchBarNode",
        "//submodules/AppBundle:AppBundle",
        "//submodules/ComponentFlow",
        "//submodules/Components/BundleIconComponent",
        "//submodules/FlowgramUI/Components/EdgeEffect",
        "//submodules/FlowgramUI/Components/GlassBarButtonComponent",
        "//submodules/FlowgramUI/Components/SearchInputPanelComponent",
    ],
    visibility = [
        "//visibility:public",
    ],
)
