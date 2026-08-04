load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "WallpaperGridScreen",
    module_name = "WallpaperGridScreen",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/AsyncDisplayKit",
        "//submodules/Display",
        "//submodules/Postbox",
        "//submodules/FlowgramCore",
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/FlowgramPresentationData",
        "//submodules/AccountContext",
        "//submodules/PresentationDataUtils",
        "//submodules/WallpaperBackgroundNode",
        "//submodules/ComponentFlow",
        "//submodules/SolidRoundedButtonNode",
        "//submodules/AppBundle",
        "//submodules/PremiumUI",
        "//submodules/WallpaperResources",
        "//submodules/HexColor",
        "//submodules/MergeLists",
        "//submodules/ShareController",
        "//submodules/GalleryUI",
        "//submodules/GridMessageSelectionNode",
        "//submodules/SearchUI",
        "//submodules/MediaPickerUI",
        "//submodules/ItemListPeerActionItem",
        "//submodules/FlowgramUI/Components/Settings/WallpaperGalleryScreen",
        "//submodules/FlowgramUI/Components/Settings/SettingsThemeWallpaperNode",
        "//submodules/FlowgramUI/Components/Settings/ThemeAccentColorScreen",
        "//submodules/FlowgramUI/Components/PremiumLockButtonSubtitleComponent",
        "//submodules/FlowgramUI/Components/Settings/BoostLevelIconComponent",
    ],
    visibility = [
        "//visibility:public",
    ],
)
