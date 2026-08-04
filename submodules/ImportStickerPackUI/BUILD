load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "ImportStickerPackUI",
    module_name = "ImportStickerPackUI",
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
        "//submodules/AccountContext:AccountContext",
        "//submodules/FlowgramUIPreferences:FlowgramUIPreferences",
        "//submodules/ShareController:ShareController",
        "//submodules/ItemListUI:ItemListUI",
        "//submodules/StickerResources:StickerResources",
        "//submodules/AlertUI:AlertUI",
        "//submodules/PresentationDataUtils:PresentationDataUtils",
        "//submodules/TextFormat:TextFormat",
        "//submodules/MergeLists:MergeLists",
        "//submodules/ActivityIndicator:ActivityIndicator",
        "//submodules/AnimatedStickerNode:AnimatedStickerNode",
        "//submodules/FlowgramAnimatedStickerNode:FlowgramAnimatedStickerNode",
        "//submodules/ShimmerEffect:ShimmerEffect",
        "//submodules/UndoUI:UndoUI",
        "//submodules/ContextUI:ContextUI",
        "//submodules/RadialStatusNode:RadialStatusNode",
        "//submodules/StickerPackPreviewUI:StickerPackPreviewUI",
    ],
    visibility = [
        "//visibility:public",
    ],
)
