import Foundation
import SwiftSignalKit
import FlowgramCore
import FlowgramPresentationData

public enum WallpaperUploadManagerStatus {
    case none
    case uploading(FlowgramWallpaper, Float)
    case uploaded(FlowgramWallpaper, FlowgramWallpaper)
    
    public var wallpaper: FlowgramWallpaper? {
        switch self {
        case let .uploading(wallpaper, _), let .uploaded(wallpaper, _):
            return wallpaper
        default:
            return nil
        }
    }
}

public protocol WallpaperUploadManager: AnyObject {
    func stateSignal() -> Signal<WallpaperUploadManagerStatus, NoError>
    func presentationDataUpdated(_ presentationData: PresentationData)
}
