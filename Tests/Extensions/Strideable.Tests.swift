import Testing
import Tuplé

enum Strideable_Tests {
  @Test static func stride() throws {
    let stride = Int.stride(from: 1, by: 2, shape: Vectuple3<Never>.self)
    #expect(stride == (1, 3, 5))
  }
}
