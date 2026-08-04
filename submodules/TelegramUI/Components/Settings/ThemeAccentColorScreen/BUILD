load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "ThemeAccentColorScreen",
    module_name = "ThemeAccentColorScreen",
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
        "//submodules/ItemListUI",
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
        "//submodules/ChatListUI",
        "//submodules/FlowgramUI/Components/Settings/WallpaperGalleryScreen",
        "//submodules/FlowgramUI/Components/Settings/SettingsThemeWallpaperNode",
        "//submodules/FlowgramUI/Components/Settings/GenerateThemeName",
        "//submodules/FlowgramUI/Components/PremiumLockButtonSubtitleComponent",
    ],
    visibility = [
        "//visibility:public",
    ],
)
