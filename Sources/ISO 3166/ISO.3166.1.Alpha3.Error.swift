extension ISO.`3166`.`1`.Alpha3 {

    public enum Error: Swift::Error, Sendable, Equatable {

        case invalidCodeLength(Int)

        case invalidCharacters(String)

        case invalidAlpha3Code(String)
    }
}

extension ISO.`3166`.`1`.Alpha3.Error: Swift.Hashable {}
