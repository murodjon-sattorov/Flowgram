import Foundation
import Postbox

public class EmbeddedMediaStickersMessageAttribute: MessageAttribute {
    public let files: [FlowgramMediaFile]
    
    public init(files: [FlowgramMediaFile]) {
        self.files = files
    }
    
    required public init(decoder: PostboxDecoder) {
        self.files = decoder.decodeObjectArrayWithDecoderForKey("files")
    }
    
    public func encode(_ encoder: PostboxEncoder) {
        encoder.encodeObjectArray(self.files, forKey: "files")
    }
}
