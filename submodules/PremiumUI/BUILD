load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")
load(
    "@build_bazel_rules_apple//apple:resources.bzl",
    "apple_resource_bundle",
    "apple_resource_group",
)
load("//build-system/bazel-utils:plist_fragment.bzl",
    "plist_fragment",
)

filegroup(
    name = "PremiumUIMetalResources",
    srcs = glob([
        "MetalResources/**/*.*",
    ]),
    visibility = ["//visibility:public"],
)

plist_fragment(
    name = "PremiumUIBundleInfoPlist",
    extension = "plist",
    template =
    """
    <key>CFBundleIdentifier</key>
    <string>org.telegram.PremiumUI</string>
    <key>CFBundleDevelopmentRegion</key>
    <string>en</string>
    <key>CFBundleName</key>
    <string>PremiumUI</string>
    """
)

apple_resource_bundle(
    name = "PremiumUIBundle",
    infoplists = [
        ":PremiumUIBundleInfoPlist",
    ],
    resources = [
        ":PremiumUIMetalResources",
    ],
)

filegroup(
    name = "PremiumUIResources",
    srcs = glob([
        "Resources/**/*",
    ], exclude = ["Resources/**/.*"]),
    visibility = ["//visibility:public"],
)

swift_library(
    name = "PremiumUI",
    module_name = "PremiumUI",
    srcs = glob([
		"Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    data = [
        ":PremiumUIBundle",
    ],
    deps = [
        "//submodules/SSignalKit/SwiftSignalKit:SwiftSignalKit",
        "//submodules/AsyncDisplayKit:AsyncDisplayKit",
        "//submodules/Display:Display",
        "//submodules/Postbox:Postbox",
        "//submodules/FlowgramCore:FlowgramCore",
        "//submodules/FlowgramPresentationData:FlowgramPresentationData",
        "//submodules/FlowgramUIPreferences:FlowgramUIPreferences",
        "//submodules/AccountContext:AccountContext",
        "//submodules/FlowgramStringFormatting:FlowgramStringFormatting",
        "//submodules/AppBundle:AppBundle",
        "//submodules/AnimatedStickerNode:AnimatedStickerNode",
        "//submodules/FlowgramAnimatedStickerNode:FlowgramAnimatedStickerNode",
        "//submodules/SolidRoundedButtonNode:SolidRoundedButtonNode",
        "//submodules/PresentationDataUtils:PresentationDataUtils",
        "//submodules/ReactionSelectionNode:ReactionSelectionNode",
        "//submodules/InAppPurchaseManager:InAppPurchaseManager",
        "//submodules/ConfettiEffect:ConfettiEffect",
        "//submodules/TextFormat:TextFormat",
        "//submodules/GZip:GZip",
        "//submodules/InstantPageCache:InstantPageCache",
        "//submodules/MediaPlayer:UniversalMediaPlayer",
        "//submodules/FlowgramUniversalVideoContent:FlowgramUniversalVideoContent",
        "//submodules/RadialStatusNode:RadialStatusNode",
        "//submodules/ShimmerEffect:ShimmerEffect",
        "//submodules/LegacyComponents:LegacyComponents",
        "//submodules/CheckNode:CheckNode",
        "//submodules/ComponentFlow:ComponentFlow",
        "//submodules/Components/ViewControllerComponent:ViewControllerComponent",
        "//submodules/Components/MultilineTextComponent:MultilineTextComponent",
        "//submodules/Components/MultilineTextWithEntitiesComponent:MultilineTextWithEntitiesComponent",
        "//submodules/Components/SheetComponent",
        "//submodules/Components/ResizableSheetComponent",
        "//submodules/Components/BundleIconComponent:BundleIconComponent",
        "//submodules/Components/SolidRoundedButtonComponent:SolidRoundedButtonComponent",
        "//submodules/Components/BlurredBackgroundComponent:BlurredBackgroundComponent",
        "//submodules/FlowgramUI/Components/EmojiStatusComponent",
        "//submodules/FlowgramUI/Components/AnimationCache:AnimationCache",
        "//submodules/FlowgramUI/Components/MultiAnimationRenderer:MultiAnimationRenderer",
        "//submodules/FlowgramUI/Components/Stories/AvatarStoryIndicatorComponent",
        "//submodules/Components/BalancedTextComponent",
        "//submodules/ItemListPeerItem:ItemListPeerItem",
        "//submodules/ItemListPeerActionItem:ItemListPeerActionItem",
        "//submodules/FlowgramUI/Components/ItemListDatePickerItem:ItemListDatePickerItem",
        "//submodules/FlowgramUI/Components/ShareWithPeersScreen",
        "//submodules/FlowgramUI/Components/ButtonComponent",
        "//submodules/FlowgramUI/Components/Utils/RoundedRectWithTailPath",
        "//submodules/CountrySelectionUI",
        "//submodules/FlowgramUI/Components/Stories/PeerListItemComponent",
        "//submodules/InvisibleInkDustNode",
        "//submodules/AlertUI",
        "//submodules/FlowgramUI/Components/Chat/MergedAvatarsNode",
        "//submodules/FlowgramUI/Components/LottieComponent",
        "//submodules/FlowgramUI/Components/ListSectionComponent",
        "//submodules/FlowgramUI/Components/ListActionItemComponent",
        "//submodules/FlowgramUI/Components/EmojiStatusSelectionComponent",
        "//submodules/FlowgramUI/Components/EntityKeyboard",
        "//submodules/FlowgramUI/Components/PremiumPeerShortcutComponent",
        "//submodules/FlowgramUI/Components/EmojiActionIconComponent",
        "//submodules/FlowgramUI/Components/ScrollComponent",
        "//submodules/FlowgramUI/Components/Premium/PremiumStarComponent",
        "//submodules/FlowgramUI/Components/Premium/PremiumCoinComponent",
        "//submodules/FlowgramUI/Components/GlassBarButtonComponent",
        "//submodules/FlowgramUI/Components/EdgeEffect",
        "//submodules/FlowgramUI/Components/Gifts/TableComponent",
        "//submodules/FlowgramUI/Components/Gifts/PeerTableCellComponent",
        "//submodules/FlowgramUI/Components/AlertComponent",
    ],
    visibility = [
        "//visibility:public",
    ],
)
