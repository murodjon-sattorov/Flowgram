import Postbox

public enum EngineMedia: Equatable {
    public typealias Id = MediaId

    case image(FlowgramMediaImage)
    case file(FlowgramMediaFile)
    case geo(FlowgramMediaMap)
    case contact(FlowgramMediaContact)
    case action(FlowgramMediaAction)
    case dice(FlowgramMediaDice)
    case expiredContent(FlowgramMediaExpiredContent)
    case game(FlowgramMediaGame)
    case invoice(FlowgramMediaInvoice)
    case poll(FlowgramMediaPoll)
    case unsupported(FlowgramMediaUnsupported)
    case webFile(FlowgramMediaWebFile)
    case webpage(FlowgramMediaWebpage)
    case story(FlowgramMediaStory)
    case giveaway(FlowgramMediaGiveaway)
    case giveawayResults(FlowgramMediaGiveawayResults)
    case paidContent(FlowgramMediaPaidContent)
    case todo(FlowgramMediaTodo)
    case liveStream(FlowgramMediaLiveStream)
}

public extension EngineMedia {
    var id: Id? {
        switch self {
        case let .image(image):
            return image.id
        case let .file(file):
            return file.id
        case let .geo(geo):
            return geo.id
        case let .contact(contact):
            return contact.id
        case let .action(action):
            return action.id
        case let .dice(dice):
            return dice.id
        case let .expiredContent(expiredContent):
            return expiredContent.id
        case let .game(game):
            return game.id
        case let .invoice(invoice):
            return invoice.id
        case let .poll(poll):
            return poll.id
        case let .unsupported(unsupported):
            return unsupported.id
        case let .webFile(webFile):
            return webFile.id
        case let .webpage(webpage):
            return webpage.id
        case let .story(story):
            return story.id
        case let .giveaway(giveaway):
            return giveaway.id
        case let .giveawayResults(giveawayResults):
            return giveawayResults.id
        case let .paidContent(paidContent):
            return paidContent.id
        case .todo:
            return nil
        case .liveStream:
            return nil
        }
    }
}

public extension EngineMedia {
    init(_ media: Media) {
        switch media {
        case let image as FlowgramMediaImage:
            self = .image(image)
        case let file as FlowgramMediaFile:
            self = .file(file)
        case let geo as FlowgramMediaMap:
            self = .geo(geo)
        case let contact as FlowgramMediaContact:
            self = .contact(contact)
        case let action as FlowgramMediaAction:
            self = .action(action)
        case let dice as FlowgramMediaDice:
            self = .dice(dice)
        case let expiredContent as FlowgramMediaExpiredContent:
            self = .expiredContent(expiredContent)
        case let game as FlowgramMediaGame:
            self = .game(game)
        case let invoice as FlowgramMediaInvoice:
            self = .invoice(invoice)
        case let poll as FlowgramMediaPoll:
            self = .poll(poll)
        case let unsupported as FlowgramMediaUnsupported:
            self = .unsupported(unsupported)
        case let webFile as FlowgramMediaWebFile:
            self = .webFile(webFile)
        case let webpage as FlowgramMediaWebpage:
            self = .webpage(webpage)
        case let story as FlowgramMediaStory:
            self = .story(story)
        case let giveaway as FlowgramMediaGiveaway:
            self = .giveaway(giveaway)
        case let giveawayResults as FlowgramMediaGiveawayResults:
            self = .giveawayResults(giveawayResults)
        case let paidContent as FlowgramMediaPaidContent:
            self = .paidContent(paidContent)
        case let todo as FlowgramMediaTodo:
            self = .todo(todo)
        case let liveStream as FlowgramMediaLiveStream:
            self = .liveStream(liveStream)
        default:
            preconditionFailure()
        }
    }

    func _asMedia() -> Media {
        switch self {
        case let .image(image):
            return image
        case let .file(file):
            return file
        case let .geo(geo):
            return geo
        case let .contact(contact):
            return contact
        case let .action(action):
            return action
        case let .dice(dice):
            return dice
        case let .expiredContent(expiredContent):
            return expiredContent
        case let .game(game):
            return game
        case let .invoice(invoice):
            return invoice
        case let .poll(poll):
            return poll
        case let .unsupported(unsupported):
            return unsupported
        case let .webFile(webFile):
            return webFile
        case let .webpage(webpage):
            return webpage
        case let .story(story):
            return story
        case let .giveaway(giveaway):
            return giveaway
        case let .giveawayResults(giveawayResults):
            return giveawayResults
        case let .paidContent(paidContent):
            return paidContent
        case let .todo(todo):
            return todo
        case let .liveStream(liveStream):
            return liveStream
        }
    }
}
