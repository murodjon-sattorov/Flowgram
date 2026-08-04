import Foundation
import Postbox


public final class FlowgramMediaUnsupported: Media, Equatable {
    public let id: MediaId? = nil
    public let peerIds: [PeerId] = []
    
    public init() {
    }
    
    public init(decoder: PostboxDecoder) {
    }
    
    public func encode(_ encoder: PostboxEncoder) {
    }
    
    public static func ==(lhs: FlowgramMediaUnsupported, rhs: FlowgramMediaUnsupported) -> Bool {
        return lhs.isEqual(to: rhs)
    }
    
    public func isEqual(to other: Media) -> Bool {
        if other is FlowgramMediaUnsupported {
            return true
        }
        return false
    }
    
    public func isSemanticallyEqual(to other: Media) -> Bool {
        return self.isEqual(to: other)
    }
}
