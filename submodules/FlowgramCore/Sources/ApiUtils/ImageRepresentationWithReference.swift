import Foundation

public struct ImageRepresentationWithReference: Equatable {
    public let representation: FlowgramMediaImageRepresentation
    public let reference: MediaResourceReference
    
    public init(representation: FlowgramMediaImageRepresentation, reference: MediaResourceReference) {
        self.representation = representation
        self.reference = reference
    }
}


public struct VideoRepresentationWithReference: Equatable {
    public let representation: FlowgramMediaImage.VideoRepresentation
    public let reference: MediaResourceReference
    
    public init(representation: FlowgramMediaImage.VideoRepresentation, reference: MediaResourceReference) {
        self.representation = representation
        self.reference = reference
    }
}
