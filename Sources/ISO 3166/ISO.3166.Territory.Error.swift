extension ISO.`3166`.Territory {

    public enum Error: Swift::Error, Sendable, Equatable {

        case country(ISO.`3166`.Alpha2.Error)

        case subdivision(ISO.`3166`.Subdivision.Error)

        case exceptional(ISO.`3166`.Exceptional.Error)
    }
}

extension ISO.`3166`.Territory.Error: Swift.Hashable {}
