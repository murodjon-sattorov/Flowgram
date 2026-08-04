import Foundation
import FlatBuffers
import FlatSerialization

public enum FlowgramPeerAccessHash: Hashable {
    case personal(Int64)
    case genericPublic(Int64)
    
    public var value: Int64 {
        switch self {
        case let .personal(personal):
            return personal
        case let .genericPublic(genericPublic):
            return genericPublic
        }
    }
    
    public init(flatBuffersObject: FlowgramCore_FlowgramPeerAccessHash) throws {
        switch flatBuffersObject.valueType {
        case .flowgrampeeraccesshashPersonal:
            guard let personal = flatBuffersObject.value(type: FlowgramCore_FlowgramPeerAccessHash_Personal.self) else {
                throw FlatBuffersError.missingRequiredField()
            }
            self = .personal(personal.accessHash)
        case .flowgrampeeraccesshashGenericpublic:
            guard let genericPublic = flatBuffersObject.value(type: FlowgramCore_FlowgramPeerAccessHash_GenericPublic.self) else {
                throw FlatBuffersError.missingRequiredField()
            }
            self = .genericPublic(genericPublic.accessHash)
        case .none_:
            throw FlatBuffersError.missingRequiredField()
        }
    }
    
    public func encodeToFlatBuffers(builder: inout FlatBufferBuilder) -> Offset {
        let valueType: FlowgramCore_FlowgramPeerAccessHash_Value
        let valueOffset: Offset
        
        switch self {
        case let .personal(accessHash):
            valueType = .flowgrampeeraccesshashPersonal
            let start = FlowgramCore_FlowgramPeerAccessHash_Personal.startFlowgramPeerAccessHash_Personal(&builder)
            FlowgramCore_FlowgramPeerAccessHash_Personal.add(accessHash: accessHash, &builder)
            valueOffset = FlowgramCore_FlowgramPeerAccessHash_Personal.endFlowgramPeerAccessHash_Personal(&builder, start: start)
        case let .genericPublic(accessHash):
            valueType = .flowgrampeeraccesshashGenericpublic
            let start = FlowgramCore_FlowgramPeerAccessHash_GenericPublic.startFlowgramPeerAccessHash_GenericPublic(&builder)
            FlowgramCore_FlowgramPeerAccessHash_GenericPublic.add(accessHash: accessHash, &builder)
            valueOffset = FlowgramCore_FlowgramPeerAccessHash_GenericPublic.endFlowgramPeerAccessHash_GenericPublic(&builder, start: start)
        }
        
        let start = FlowgramCore_FlowgramPeerAccessHash.startFlowgramPeerAccessHash(&builder)
        FlowgramCore_FlowgramPeerAccessHash.add(valueType: valueType, &builder)
        FlowgramCore_FlowgramPeerAccessHash.add(value: valueOffset, &builder)
        return FlowgramCore_FlowgramPeerAccessHash.endFlowgramPeerAccessHash(&builder, start: start)
    }
}
