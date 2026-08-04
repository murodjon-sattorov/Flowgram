import Postbox
import FlatBuffers
import FlatSerialization

public extension PeerId {
    init(flatBuffersObject: FlowgramCore_PeerId) {
        self.init(namespace: PeerId.Namespace._internalFromInt32Value(flatBuffersObject.namespace), id: PeerId.Id._internalFromInt64Value(flatBuffersObject.id))
    }
}

public extension MessageId {
    init(flatBuffersObject: FlowgramCore_MessageId) {
        self.init(peerId: PeerId(flatBuffersObject: flatBuffersObject.peerId), namespace: flatBuffersObject.namespace, id: flatBuffersObject.id)
    }
}

public extension MessageReference {
    init(flatBuffersObject: FlowgramCore_MessageReference) throws {
        self.init(content: .message(
            peer: try PeerReference(flatBuffersObject: flatBuffersObject.peer),
            author: try flatBuffersObject.author.flatMap { try PeerReference(flatBuffersObject: $0) },
            id: MessageId(flatBuffersObject: flatBuffersObject.messageId),
            timestamp: flatBuffersObject.timestamp,
            incoming: flatBuffersObject.incoming,
            secret: flatBuffersObject.secret,
            threadId: flatBuffersObject.threadId == Int64.min ? nil : flatBuffersObject.threadId)
        )
    }
    
    func encodeToFlatBuffers(builder: inout FlatBufferBuilder) -> Offset? {
        switch self.content {
        case let .message(peer, author, id, timestamp, incoming, secret, threadId):
            let peerOffset = peer.encodeToFlatBuffers(builder: &builder)
            let authorOffset = author.flatMap { $0.encodeToFlatBuffers(builder: &builder) }
            
            let start = FlowgramCore_MessageReference.startMessageReference(&builder)
            
            FlowgramCore_MessageReference.add(peer: peerOffset, &builder)
            if let authorOffset {
                FlowgramCore_MessageReference.add(author: authorOffset, &builder)
            }
            FlowgramCore_MessageReference.add(messageId: FlowgramCore_MessageId(peerId: FlowgramCore_PeerId(namespace: id.peerId.namespace._internalGetInt32Value(), id: id.peerId.id._internalGetInt64Value()), namespace: id.namespace, id: id.id), &builder)
            FlowgramCore_MessageReference.add(timestamp: timestamp, &builder)
            FlowgramCore_MessageReference.add(incoming: incoming, &builder)
            FlowgramCore_MessageReference.add(secret: secret, &builder)
            FlowgramCore_MessageReference.add(threadId: threadId ?? Int64.min, &builder)
            
            return FlowgramCore_MessageReference.endMessageReference(&builder, start: start)
        case .none:
            return nil
        }
    }
}

public extension WebpageReference {
    init(flatBuffersObject: FlowgramCore_WebpageReference) throws {
        self.init(content: .webPage(id: flatBuffersObject.webpageId, url: flatBuffersObject.url))
    }
    
    func encodeToFlatBuffers(builder: inout FlatBufferBuilder) -> Offset? {
        switch self.content {
        case let .webPage(id, url):
            let urlOffset = builder.create(string: url)
            
            let start = FlowgramCore_WebpageReference.startWebpageReference(&builder)
            
            FlowgramCore_WebpageReference.add(webpageId: id, &builder)
            FlowgramCore_WebpageReference.add(url: urlOffset, &builder)
            
            return FlowgramCore_WebpageReference.endWebpageReference(&builder, start: start)
        case .none:
            return nil
        }
    }
}

public extension PartialMediaReference {
    init?(flatBuffersObject: FlowgramCore_PartialMediaReference) throws {
        switch flatBuffersObject.valueType {
        case .partialmediareferenceMessage:
            guard let value = flatBuffersObject.value(type: FlowgramCore_PartialMediaReference_Message.self) else {
                throw FlatBuffersError.missingRequiredField()
            }
            if let message = value.message {
                self = .message(message: try MessageReference(flatBuffersObject: message))
            } else {
                self = .message(message: MessageReference(content: .none))
            }
        case .partialmediareferenceWebpage:
            guard let value = flatBuffersObject.value(type: FlowgramCore_PartialMediaReference_WebPage.self) else {
                throw FlatBuffersError.missingRequiredField()
            }
            if let webPage = value.webPage {
                self = .webPage(webPage: try WebpageReference(flatBuffersObject: webPage))
            } else {
                self = .webPage(webPage: WebpageReference(content: .none))
            }
        case .partialmediareferenceStickerpack:
            guard let value = flatBuffersObject.value(type: FlowgramCore_PartialMediaReference_StickerPack.self) else {
                throw FlatBuffersError.missingRequiredField()
            }
            self = .stickerPack(stickerPack: try StickerPackReference(flatBuffersObject: value.stickerPack))
        case .partialmediareferenceSavedgif:
            self = .savedGif
        case .partialmediareferenceSavedsticker:
            self = .savedSticker
        case .partialmediareferenceRecentsticker:
            self = .recentSticker
        case .partialmediareferenceSavedmusic:
            guard let value = flatBuffersObject.value(type: FlowgramCore_PartialMediaReference_SavedMusic.self) else {
                throw FlatBuffersError.missingRequiredField()
            }
            if let peer = value.peer {
                self = .savedMusic(peer: try PeerReference(flatBuffersObject: peer))
            } else {
                return nil
            }
        case .none_:
            throw FlatBuffersError.missingRequiredField()
        }
    }
    
    func encodeToFlatBuffers(builder: inout FlatBufferBuilder) -> Offset {
        let valueType: FlowgramCore_PartialMediaReference_Value
        let valueOffset: Offset
        switch self {
        case let .message(message):
            let messageOffset = message.encodeToFlatBuffers(builder: &builder)
            let start = FlowgramCore_PartialMediaReference_Message.startPartialMediaReference_Message(&builder)
            if let messageOffset {
                FlowgramCore_PartialMediaReference_Message.add(message: messageOffset, &builder)
            }
            valueType = .partialmediareferenceMessage
            valueOffset = FlowgramCore_PartialMediaReference_Message.endPartialMediaReference_Message(&builder, start: start)
        case let .webPage(webPage):
            let webpageOffset = webPage.encodeToFlatBuffers(builder: &builder)
            let start = FlowgramCore_PartialMediaReference_WebPage.startPartialMediaReference_WebPage(&builder)
            if let webpageOffset {
                FlowgramCore_PartialMediaReference_WebPage.add(webPage: webpageOffset, &builder)
            }
            valueType = .partialmediareferenceWebpage
            valueOffset = FlowgramCore_PartialMediaReference_WebPage.endPartialMediaReference_WebPage(&builder, start: start)
        case let .stickerPack(stickerPack):
            let stickerPackOffset = stickerPack.encodeToFlatBuffers(builder: &builder)
            let start = FlowgramCore_PartialMediaReference_StickerPack.startPartialMediaReference_StickerPack(&builder)
            FlowgramCore_PartialMediaReference_StickerPack.add(stickerPack: stickerPackOffset, &builder)
            valueType = .partialmediareferenceStickerpack
            valueOffset = FlowgramCore_PartialMediaReference_StickerPack.endPartialMediaReference_StickerPack(&builder, start: start)
        case .savedGif:
            let start = FlowgramCore_PartialMediaReference_SavedGif.startPartialMediaReference_SavedGif(&builder)
            valueType = .partialmediareferenceSavedgif
            valueOffset = FlowgramCore_PartialMediaReference_SavedGif.endPartialMediaReference_SavedGif(&builder, start: start)
        case .savedSticker:
            let start = FlowgramCore_PartialMediaReference_SavedSticker.startPartialMediaReference_SavedSticker(&builder)
            valueType = .partialmediareferenceSavedsticker
            valueOffset = FlowgramCore_PartialMediaReference_SavedSticker.endPartialMediaReference_SavedSticker(&builder, start: start)
        case .recentSticker:
            let start = FlowgramCore_PartialMediaReference_RecentSticker.startPartialMediaReference_RecentSticker(&builder)
            valueType = .partialmediareferenceRecentsticker
            valueOffset = FlowgramCore_PartialMediaReference_RecentSticker.endPartialMediaReference_RecentSticker(&builder, start: start)
        case let .savedMusic(peer):
            let peerOffset = peer.encodeToFlatBuffers(builder: &builder)
            let start = FlowgramCore_PartialMediaReference_SavedMusic.startPartialMediaReference_SavedMusic(&builder)
            FlowgramCore_PartialMediaReference_SavedMusic.add(peer: peerOffset, &builder)
            valueType = .partialmediareferenceSavedmusic
            valueOffset = FlowgramCore_PartialMediaReference_SavedMusic.endPartialMediaReference_SavedMusic(&builder, start: start)
        }
        
        return FlowgramCore_PartialMediaReference.createPartialMediaReference(&builder, valueType: valueType, valueOffset: valueOffset)
    }
}
