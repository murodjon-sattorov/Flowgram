import Foundation
import FlatBuffers
import FlatSerialization
import Postbox

public func FlowgramMedia_parse(flatBuffersObject: FlowgramCore_Media) throws -> Media {
    //TODO:release support other media types
    switch flatBuffersObject.valueType {
    case .mediaFlowgrammediafile:
        guard let value = flatBuffersObject.value(type: FlowgramCore_Media_FlowgramMediaFile.self) else {
            throw FlatBuffersError.missingRequiredField()
        }
        return try FlowgramMediaFile(flatBuffersObject: value.file)
    case .mediaFlowgrammediaimage:
        guard let value = flatBuffersObject.value(type: FlowgramCore_Media_FlowgramMediaImage.self) else {
            throw FlatBuffersError.missingRequiredField()
        }
        return try FlowgramMediaImage(flatBuffersObject: value.image)
    case .none_:
        throw FlatBuffersError.missingRequiredField()
    }
}

public func FlowgramMedia_serialize(media: Media, flatBuffersBuilder builder: inout FlatBufferBuilder) -> Offset? {
    //TODO:release support other media types
    switch media {
    case let file as FlowgramMediaFile:
        let fileOffset = file.encodeToFlatBuffers(builder: &builder)
        let start = FlowgramCore_Media_FlowgramMediaFile.startMedia_FlowgramMediaFile(&builder)
        FlowgramCore_Media_FlowgramMediaFile.add(file: fileOffset, &builder)
        let offset = FlowgramCore_Media_FlowgramMediaFile.endMedia_FlowgramMediaFile(&builder, start: start)
        return FlowgramCore_Media.createMedia(&builder, valueType: .mediaFlowgrammediafile, valueOffset: offset)
    case let image as FlowgramMediaImage:
        let imageOffset = image.encodeToFlatBuffers(builder: &builder)
        let start = FlowgramCore_Media_FlowgramMediaImage.startMedia_FlowgramMediaImage(&builder)
        FlowgramCore_Media_FlowgramMediaImage.add(image: imageOffset, &builder)
        let offset = FlowgramCore_Media_FlowgramMediaImage.endMedia_FlowgramMediaImage(&builder, start: start)
        return FlowgramCore_Media.createMedia(&builder, valueType: .mediaFlowgrammediaimage, valueOffset: offset)
    default:
        assert(false)
        return nil
    }
}

public enum FlowgramMedia {
    public struct Accessor {
        let _wrappedMedia: Media?
        let _wrapped: FlowgramCore_Media?
        
        public init(_ wrapped: FlowgramCore_Media) {
            self._wrapped = wrapped
            self._wrappedMedia = nil
        }
        
        public init(_ wrapped: Media) {
            self._wrapped = nil
            self._wrappedMedia = wrapped
        }
        
        public func _parse() -> Media {
            if let _wrappedMedia = self._wrappedMedia {
                return _wrappedMedia
            } else {
                return try! FlowgramMedia_parse(flatBuffersObject: self._wrapped!)
            }
        }
    }
}

public extension FlowgramMedia.Accessor {
    var id: MediaId? {
        //TODO:release support other media types
        if let _wrappedMedia = self._wrappedMedia {
            return _wrappedMedia.id
        }
        
        switch self._wrapped!.valueType {
        case .mediaFlowgrammediafile:
            guard let value = self._wrapped!.value(type: FlowgramCore_Media_FlowgramMediaFile.self) else {
                return nil
            }
            return MediaId(value.file.fileId)
        case .mediaFlowgrammediaimage:
            guard let value = self._wrapped!.value(type: FlowgramCore_Media_FlowgramMediaImage.self) else {
                return nil
            }
            return MediaId(value.image.imageId)
        case .none_:
            return nil
        }
    }
}
