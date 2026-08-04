import Foundation
import Postbox
import FlowgramApi


extension FlowgramMediaGame {
    convenience init(apiGame: Api.Game) {
        switch apiGame {
            case let .game(gameData):
                let (id, accessHash, shortName, title, description, photo, document) = (gameData.id, gameData.accessHash, gameData.shortName, gameData.title, gameData.description, gameData.photo, gameData.document)
                var file: FlowgramMediaFile?
                if let document = document {
                    file = flowgramMediaFileFromApiDocument(document, altDocuments: [])
                }
                self.init(gameId: id, accessHash: accessHash, name: shortName, title: title, description: description, image: flowgramMediaImageFromApiPhoto(photo), file: file)
        }
    }
}
