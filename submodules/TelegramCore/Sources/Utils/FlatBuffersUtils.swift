import Foundation
import FlatBuffers
import FlatSerialization
import Postbox

#if DEBUG
public var flatBuffers_checkedGet: Bool = true
#else
public var flatBuffers_checkedGet: Bool = false
#endif

@inline(__always)
public func FlatBuffers_getRoot<T: FlatBufferObject & Verifiable>(
    byteBuffer: inout ByteBuffer,
    fileId: String? = nil,
    options: VerifierOptions = .init()
) -> T {
    if flatBuffers_checkedGet {
        return try! getCheckedRoot(byteBuffer: &byteBuffer, fileId: fileId, options: options)
    } else {
        return getRoot(byteBuffer: &byteBuffer)
    }
}

public enum FlatBuffersError: Error {
    case value_missingRequiredField(file: String, line: Int)
    case invalidUnionType
    
    public static func missingRequiredField(file: String = #file, line: Int = #line) -> FlatBuffersError {
        if flatBuffers_checkedGet {
            preconditionFailure()
        }
        
        return .value_missingRequiredField(file: file, line: line)
    }
}

public extension PeerId {
    init(_ id: FlowgramCore_PeerId) {
        self.init(namespace: PeerId.Namespace._internalFromInt32Value(id.namespace), id: PeerId.Id._internalFromInt64Value(id.id))
    }

    func asFlatBuffersObject() -> FlowgramCore_PeerId {
        return FlowgramCore_PeerId(namespace: self.namespace._internalGetInt32Value(), id: self.id._internalGetInt64Value())
    }
}

public extension MediaId {
    init(_ id: FlowgramCore_MediaId) {
        self.init(namespace: id.namespace, id: id.id)
    }

    func asFlatBuffersObject() -> FlowgramCore_MediaId {
        return FlowgramCore_MediaId(namespace: self.namespace, id: self.id)
    }
}

public extension PixelDimensions {
    init(_ dimensions: FlowgramCore_PixelDimensions) {
        self.init(width: dimensions.width, height: dimensions.height)
    }

    func asFlatBuffersObject() -> FlowgramCore_PixelDimensions {
        return FlowgramCore_PixelDimensions(width: self.width, height: self.height)
    }
}

public extension ItemCollectionId {
    init(_ id: FlowgramCore_ItemCollectionId) {
        self.init(namespace: id.namespace, id: id.id)
    }

    func asFlatBuffersObject() -> FlowgramCore_ItemCollectionId {
        return FlowgramCore_ItemCollectionId(namespace: self.namespace, id: self.id)
    }
}
