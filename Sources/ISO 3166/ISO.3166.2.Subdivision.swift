import ASCII
import Standard_Library_Extensions

extension ISO.`3166`.`2` {

    public struct Subdivision: Sendable, Equatable, Hashable {

        public let value: String

        public init(_ value: some StringProtocol) throws(Error) {
            guard value.allSatisfy({ $0.isASCII }) else {
                throw Subdivision.Error.invalidCharacters(String(value))
            }

            let normalized = value.lowercased()
            guard let dash = normalized.firstIndex(of: "-") else {
                throw Subdivision.Error.invalidFormat(normalized)
            }
            let country = normalized[..<dash]
            let region = normalized[normalized.index(after: dash)...]

            guard country.count == 2, (1...3).contains(region.count), !region.contains("-") else {
                throw Subdivision.Error.invalidFormat(normalized)
            }

            guard country.allSatisfy({ $0.ascii.isLetter }),
                region.allSatisfy({ $0.ascii.isLetter || $0.ascii.isDigit })
            else {
                throw Subdivision.Error.invalidCharacters(normalized)
            }

            guard Self.validCodes.contains(normalized) else {
                throw Subdivision.Error.invalidSubdivisionCode(normalized)
            }

            self.value = normalized
        }
    }
}

extension ISO.`3166`.`2`.Subdivision {

    internal init(unchecked value: String) {
        self.value = value
    }

    internal static let validCodes: Set<String> = {
        Set(allCases.map { $0.value })
    }()
}

extension ISO.`3166`.`2`.Subdivision {

    public var country: ISO.`3166`.`1`.Alpha2 {
        ISO.`3166`.`1`.Alpha2(unchecked: String(value.prefix(2)))
    }
}

extension ISO.`3166`.`2`.Subdivision: CustomStringConvertible {
    public var description: String { value }
}

#if !hasFeature(Embedded)
    extension ISO.`3166`.`2`.Subdivision: Codable {

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.singleValueContainer()
            try container.encode(value)
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.singleValueContainer()
            let string = try container.decode(String.self)
            try self.init(string)
        }
    }
#endif
