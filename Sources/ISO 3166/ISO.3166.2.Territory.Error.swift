extension ISO.`3166`.`2`.Territory {

    public enum Error: Swift::Error, Sendable, Equatable {

        case country(ISO.`3166`.`1`.Alpha2.Error)

        case subdivision(ISO.`3166`.`2`.Subdivision.Error)

        case exceptional(ISO.`3166`.`1`.Exceptional.Error)
    }
}

extension ISO.`3166`.`2`.Territory.Error: Swift.Hashable {}
