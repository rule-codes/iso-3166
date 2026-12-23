import Standard_Library_Extensions

extension ISO.`3166`.`1` {

    public enum Error: Swift::Error, Sendable, Equatable {

        case invalidCodeLength(Int)

        case invalidCharacters(String)

        case invalidAlpha2Code(String)

        case invalidAlpha3Code(String)

        case invalidNumericCode(String)
    }
}

extension ISO.`3166`.`1`.Error: Swift.Hashable {}
