extension ISO.`3166`.Subdivision {

    public enum Error: Swift::Error, Sendable, Equatable {

        case invalidFormat(String)

        case invalidCharacters(String)

        case invalidSubdivisionCode(String)
    }
}

extension ISO.`3166`.Subdivision.Error: Swift.Hashable {}
