import ISO_3166
import Testing

@Suite
struct `ISO.3166.Alpha2 Tests` {
    @Test
    func `an old path and its part's path are one type`() {
        #expect(ISO.`3166`.Alpha2.self == ISO.`3166`.`1`.Alpha2.self)
        #expect(ISO.`3166`.Code.self == ISO.`3166`.`1`.Code.self)
        #expect(ISO.`3166`.Error.self == ISO.`3166`.`1`.Error.self)
        #expect(ISO.`3166`.Subdivision.self == ISO.`3166`.`2`.Subdivision.self)
        #expect(ISO.`3166`.Territory.self == ISO.`3166`.`2`.Territory.self)
        #expect(ISO.`3166`.Subdivision.Error.self == ISO.`3166`.`2`.Subdivision.Error.self)
    }
}
