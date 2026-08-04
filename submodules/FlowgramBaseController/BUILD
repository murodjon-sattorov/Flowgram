load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "FlowgramBaseController",
    module_name = "FlowgramBaseController",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
    	"//submodules/SSignalKit/SwiftSignalKit:SwiftSignalKit",
        "//submodules/FlowgramCore:FlowgramCore",
        "//submodules/AsyncDisplayKit:AsyncDisplayKit",
        "//submodules/Display:Display",
        "//submodules/AvatarNode:AvatarNode",
        "//submodules/FlowgramStringFormatting:FlowgramStringFormatting",
        "//submodules/LiveLocationTimerNode:LiveLocationTimerNode",
        "//submodules/AccountContext:AccountContext",
        "//submodules/OverlayStatusController:OverlayStatusController",
        "//submodules/PresentationDataUtils:PresentationDataUtils",
        "//submodules/Markdown:Markdown",
        "//submodules/FlowgramCallsUI:FlowgramCallsUI",
        "//submodules/ManagedAnimationNode:ManagedAnimationNode",
        "//submodules/FlowgramNotices:FlowgramNotices",
        "//submodules/TooltipUI:TooltipUI",
        "//submodules/FlowgramUI/Components/SliderContextItem:SliderContextItem",
        "//submodules/ComponentFlow",
        "//submodules/Components/MultilineTextComponent",
        "//submodules/Components/BundleIconComponent",
        "//submodules/FlowgramUI/Components/ButtonComponent",
        "//submodules/FlowgramUI/Components/Gifts/GiftItemComponent",
        "//submodules/FlowgramUI/Components/AnimatedTextComponent",
    ],
    visibility = [
        "//visibility:public",
    ],
)
