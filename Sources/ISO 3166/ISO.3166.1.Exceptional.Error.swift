extension ISO.`3166`.`1`.Exceptional {

    public enum Error: Swift::Error, Sendable, Equatable {

        case invalidCodeLength(Int)

        case invalidCharacters(String)

        case invalidExceptionalCode(String)
    }
}

extension ISO.`3166`.`1`.Exceptional.Error: Swift.Hashable {}
