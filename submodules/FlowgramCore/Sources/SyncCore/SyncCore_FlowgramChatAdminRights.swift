import Postbox
import FlatBuffers
import FlatSerialization

public struct FlowgramChatAdminRightsFlags: OptionSet, Hashable {
    public var rawValue: Int32
    
    public init(rawValue: Int32) {
        self.rawValue = rawValue
    }
    
    public init() {
        self.rawValue = 0
    }
    
    public static let canChangeInfo = FlowgramChatAdminRightsFlags(rawValue: 1 << 0)
    public static let canPostMessages = FlowgramChatAdminRightsFlags(rawValue: 1 << 1)
    public static let canEditMessages = FlowgramChatAdminRightsFlags(rawValue: 1 << 2)
    public static let canDeleteMessages = FlowgramChatAdminRightsFlags(rawValue: 1 << 3)
    public static let canBanUsers = FlowgramChatAdminRightsFlags(rawValue: 1 << 4)
    public static let canInviteUsers = FlowgramChatAdminRightsFlags(rawValue: 1 << 5)
    public static let canPinMessages = FlowgramChatAdminRightsFlags(rawValue: 1 << 7)
    public static let canAddAdmins = FlowgramChatAdminRightsFlags(rawValue: 1 << 9)
    public static let canBeAnonymous = FlowgramChatAdminRightsFlags(rawValue: 1 << 10)
    public static let canManageCalls = FlowgramChatAdminRightsFlags(rawValue: 1 << 11)
    public static let canManageTopics = FlowgramChatAdminRightsFlags(rawValue: 1 << 13)
    public static let canPostStories = FlowgramChatAdminRightsFlags(rawValue: 1 << 14)
    public static let canEditStories = FlowgramChatAdminRightsFlags(rawValue: 1 << 15)
    public static let canDeleteStories = FlowgramChatAdminRightsFlags(rawValue: 1 << 16)
    public static let canManageDirect = FlowgramChatAdminRightsFlags(rawValue: 1 << 17)
    public static let canManageRanks = FlowgramChatAdminRightsFlags(rawValue: 1 << 18)
    
    public static var all: FlowgramChatAdminRightsFlags {
        return [.canChangeInfo, .canPostMessages, .canEditMessages, .canDeleteMessages, .canBanUsers, .canInviteUsers, .canPinMessages, .canAddAdmins, .canBeAnonymous, .canManageCalls, .canManageTopics, .canPostStories, .canEditStories, .canDeleteStories, .canManageRanks]
    }
    
    public static var allChannel: FlowgramChatAdminRightsFlags {
        return [.canChangeInfo, .canPostMessages, .canEditMessages, .canDeleteMessages, .canBanUsers, .canInviteUsers, .canPinMessages, .canAddAdmins, .canManageCalls, .canManageTopics, .canPostStories, .canEditStories, .canDeleteStories, .canManageDirect]
    }
    
    public static let internal_groupSpecific: FlowgramChatAdminRightsFlags = [
        .canChangeInfo,
        .canDeleteMessages,
        .canBanUsers,
        .canInviteUsers,
        .canPinMessages,
        .canManageCalls,
        .canBeAnonymous,
        .canAddAdmins,
        .canPostStories,
        .canEditStories,
        .canDeleteStories,
        .canManageRanks
    ]
    
    public static let internal_broadcastSpecific: FlowgramChatAdminRightsFlags = [
        .canChangeInfo,
        .canPostMessages,
        .canEditMessages,
        .canDeleteMessages,
        .canManageCalls,
        .canInviteUsers,
        .canAddAdmins,
        .canPostStories,
        .canEditStories,
        .canDeleteStories,
        .canManageDirect,
        .canBanUsers
    ]
    
    public static func peerSpecific(peer: EnginePeer) -> FlowgramChatAdminRightsFlags {
        if case let .channel(channel) = peer {
            if channel.flags.contains(.isForum) {
                return internal_groupSpecific.union(.canManageTopics)
            } else if case .broadcast = channel.info {
                return internal_broadcastSpecific
            } else {
                return internal_groupSpecific
            }
        } else {
            return internal_groupSpecific
        }
    }
    
    public var count: Int {
        var result = 0
        var index = 0
        while index < 31 {
            let currentValue = self.rawValue >> Int32(index)
            index += 1
            if currentValue == 0 {
                break
            }
            
            if (currentValue & 1) != 0 {
                result += 1
            }
        }
        return result
    }
}

public struct FlowgramChatAdminRights: PostboxCoding, Codable, Equatable {
    public let rights: FlowgramChatAdminRightsFlags
    
    public init(rights: FlowgramChatAdminRightsFlags) {
        self.rights = rights
    }
    
    public init(decoder: PostboxDecoder) {
        self.rights = FlowgramChatAdminRightsFlags(rawValue: decoder.decodeInt32ForKey("f", orElse: 0))
    }
    
    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: StringCodingKey.self)
        
        self.rights = FlowgramChatAdminRightsFlags(rawValue: try container.decode(Int32.self, forKey: "f"))
    }
    
    public func encode(_ encoder: PostboxEncoder) {
        encoder.encodeInt32(self.rights.rawValue, forKey: "f")
    }
    
    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: StringCodingKey.self)
        
        try container.encode(self.rights.rawValue, forKey: "f")
    }
    
    public static func ==(lhs: FlowgramChatAdminRights, rhs: FlowgramChatAdminRights) -> Bool {
        return lhs.rights == rhs.rights
    }
    
    public init(flatBuffersObject: FlowgramCore_FlowgramChatAdminRights) throws {
        self.rights = FlowgramChatAdminRightsFlags(rawValue: flatBuffersObject.rights)
    }
    
    public func encodeToFlatBuffers(builder: inout FlatBufferBuilder) -> Offset {
        let start = FlowgramCore_FlowgramChatAdminRights.startFlowgramChatAdminRights(&builder)
        FlowgramCore_FlowgramChatAdminRights.add(rights: self.rights.rawValue, &builder)
        return FlowgramCore_FlowgramChatAdminRights.endFlowgramChatAdminRights(&builder, start: start)
    }
}
