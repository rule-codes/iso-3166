import Standard_Library_Extensions

extension ISO.`3166`.`2` {

    public enum Territory: Sendable, Equatable, Hashable {

        case country(ISO.`3166`.`1`.Alpha2)

        case subdivision(ISO.`3166`.`2`.Subdivision)

        case exceptional(ISO.`3166`.`1`.Exceptional)
    }
}

extension ISO.`3166`.`2`.Territory {

    public init(_ value: some StringProtocol) throws(Error) {
        if value.contains("-") {
            do throws(ISO.`3166`.`2`.Subdivision.Error) {
                self = .subdivision(try ISO.`3166`.`2`.Subdivision(value))
            } catch {
                throw .subdivision(error)
            }
            return
        }
        do throws(ISO.`3166`.`1`.Alpha2.Error) {
            self = .country(try ISO.`3166`.`1`.Alpha2(value))
            return
        } catch {
            guard case .invalidAlpha2Code = error else {
                throw .country(error)
            }
        }
        do throws(ISO.`3166`.`1`.Exceptional.Error) {
            self = .exceptional(try ISO.`3166`.`1`.Exceptional(value))
        } catch {
            throw .exceptional(error)
        }
    }
}

extension ISO.`3166`.`2`.Territory {

    public var value: String {
        switch self {
        case .country(let code): code.value
        case .subdivision(let code): code.value
        case .exceptional(let code): code.value
        }
    }
}

extension ISO.`3166`.`2`.Territory: CustomStringConvertible {
    public var description: String { value }
}

#if !hasFeature(Embedded)
    extension ISO.`3166`.`2`.Territory: Codable {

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

extension ISO.`3166`.`2`.Territory {

    public static let allCases: [ISO.`3166`.`2`.Territory] =
        ISO.`3166`.`1`.Alpha2.allCases.map(Self.country)
        + ISO.`3166`.`2`.Subdivision.allCases.map(Self.subdivision)
        + ISO.`3166`.`1`.Exceptional.allCases.map(Self.exceptional)
}

extension ISO.`3166`.`2`.Territory: CaseIterable {}
