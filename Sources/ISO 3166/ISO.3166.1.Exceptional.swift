import ASCII
import Standard_Library_Extensions

extension ISO.`3166`.`1` {

    public struct Exceptional: Sendable, Equatable, Hashable {

        public let value: String

        public init(_ value: some StringProtocol) throws(Error) {
            guard value.allSatisfy({ $0.isASCII }) else {
                throw Exceptional.Error.invalidCharacters(String(value))
            }

            let normalized = value.lowercased()

            guard normalized.count == 2 else {
                throw Exceptional.Error.invalidCodeLength(normalized.count)
            }

            guard normalized.allSatisfy({ $0.ascii.isLetter }) else {
                throw Exceptional.Error.invalidCharacters(normalized)
            }

            guard Self.validCodes.contains(normalized) else {
                throw Exceptional.Error.invalidExceptionalCode(normalized)
            }

            self.value = normalized
        }
    }
}

extension ISO.`3166`.`1`.Exceptional {

    internal init(unchecked value: String) {
        self.value = value
    }

    internal static let validCodes: Set<String> = {
        Set(allCases.map { $0.value })
    }()
}

extension ISO.`3166`.`1`.Exceptional: CaseIterable {
    public static let allCases: [ISO.`3166`.`1`.Exceptional] = [
        .ac, .cp, .cq, .dg, .ea, .eu, .ez, .fx, .ic, .su, .ta, .uk, .un,
    ]
}

extension ISO.`3166`.`1`.Exceptional {

    public static let ac = ISO.`3166`.`1`.Exceptional(unchecked: "ac")

    public static let cp = ISO.`3166`.`1`.Exceptional(unchecked: "cp")

    public static let cq = ISO.`3166`.`1`.Exceptional(unchecked: "cq")

    public static let dg = ISO.`3166`.`1`.Exceptional(unchecked: "dg")

    public static let ea = ISO.`3166`.`1`.Exceptional(unchecked: "ea")

    public static let eu = ISO.`3166`.`1`.Exceptional(unchecked: "eu")

    public static let ez = ISO.`3166`.`1`.Exceptional(unchecked: "ez")

    public static let fx = ISO.`3166`.`1`.Exceptional(unchecked: "fx")

    public static let ic = ISO.`3166`.`1`.Exceptional(unchecked: "ic")

    public static let su = ISO.`3166`.`1`.Exceptional(unchecked: "su")

    public static let ta = ISO.`3166`.`1`.Exceptional(unchecked: "ta")

    public static let uk = ISO.`3166`.`1`.Exceptional(unchecked: "uk")

    public static let un = ISO.`3166`.`1`.Exceptional(unchecked: "un")
}

extension ISO.`3166`.`1`.Exceptional: CustomStringConvertible {
    public var description: String { value }
}

#if !hasFeature(Embedded)
    extension ISO.`3166`.`1`.Exceptional: Codable {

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
