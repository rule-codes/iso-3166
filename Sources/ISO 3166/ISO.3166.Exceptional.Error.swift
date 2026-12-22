extension ISO.`3166`.Exceptional {

    public enum Error: Swift::Error, Sendable, Equatable {

        case invalidCodeLength(Int)

        case invalidCharacters(String)

        case invalidExceptionalCode(String)
    }
}

extension ISO.`3166`.Exceptional.Error: Swift.Hashable {}
