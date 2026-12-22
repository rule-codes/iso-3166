extension ISO.`3166`.Numeric {

    public enum Error: Swift::Error, Sendable, Equatable {

        case invalidCodeLength(Int)

        case invalidCharacters(String)

        case invalidNumericCode(String)
    }
}

extension ISO.`3166`.Numeric.Error: Swift.Hashable {}
