import Foundation

private var flowgramApiLogger: (String) -> Void = { _ in }

public func setFlowgramApiLogger(_ f: @escaping (String) -> Void) {
    flowgramApiLogger = f
}

func flowgramApiLog(_ what: @autoclosure () -> String) {
    flowgramApiLogger(what())
}
