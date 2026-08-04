load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "HorizontalTabsComponent",
    module_name = "HorizontalTabsComponent",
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
        "//submodules/AccountContext",
        "//submodules/FlowgramCore",
        "//submodules/AsyncDisplayKit",
        "//submodules/AnimationUI",
        "//submodules/Components/ComponentDisplayAdapters",
        "//submodules/Components/MultilineTextWithEntitiesComponent",
        "//submodules/FlowgramUI/Components/LiquidLens",
        "//submodules/FlowgramUI/Components/TextBadgeComponent",
        "//submodules/FlowgramUI/Components/HeaderPanelContainerComponent",
    ],
    visibility = [
        "//visibility:public",
    ],
)
