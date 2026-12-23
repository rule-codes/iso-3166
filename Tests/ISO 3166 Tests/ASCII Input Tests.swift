import Testing

@testable import ISO_3166

enum `ASCII Input Tests` {}

extension `ASCII Input Tests` {
    @Suite
    struct `ASCII input` {
        @Test
        func `a Kelvin sign that lowercases to k is refused`() {
            #expect(throws: ISO.`3166`.`1`.Alpha2.Error.self) { try ISO.`3166`.`1`.Alpha2("S\u{212A}") }
            #expect(throws: ISO.`3166`.`1`.Alpha3.Error.self) { try ISO.`3166`.`1`.Alpha3("SV\u{212A}") }
            #expect(throws: ISO.`3166`.`1`.Error.self) { try ISO.`3166`.`1`.Code("\u{212A}R") }
        }

        @Test
        func `ASCII codes in any case still parse`() throws {
            _ = try ISO.`3166`.`1`.Alpha2("sk")
            _ = try ISO.`3166`.`1`.Alpha2("SK")
            _ = try ISO.`3166`.`1`.Alpha3("svk")
        }
    }
}
