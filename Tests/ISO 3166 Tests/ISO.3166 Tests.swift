import ISO_3166
import Testing

@Suite
struct `ISO.3166 Tests` {
    @Test
    func `the family's namespace is named by its number`() {
        #expect("\(ISO.`3166`.self)" == "`3166`")
    }
}
