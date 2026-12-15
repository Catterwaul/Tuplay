import Testing
import Tuplé

enum TypeMethod_Tests {
  @Test static func equatable() {
    let tuple8 = (true, 2, "3", false, 5, "6", 7, "8")
    #expect(tuple8 == tuple8)

    // Modifying tuple8 and then comparing will not compile.
    let notTuple8 = (false, 2, "3", false, 5, "6", 7, "8")
    #expect(tuple8 != notTuple8)

    #expect(
      zip((true, 1, "2"), ("3", 4, false))
      !=
      ((false, "3"), (1, 4), ("2", false))
    )
  }

  @Test static func _repeat() throws {
    var counter = 0
    #expect(`repeat`(Vectuple3<()>.self) { defer { counter += 1 }; return counter } == (0, 1, 2))
    #expect(counter == 3)
    #expect(isEmpty(`repeat`(Void.self) { 0 }))

    struct 🙀: Error { }
    var calls = 0
    #expect(throws: 🙀.self) {
      try `repeat`(Vectuple4<Int>.self) { () throws(🙀) in
        calls += 1
        if calls == 3 { throw 🙀() }
        return calls
      }
    }
    #expect(calls == 3)

    #expect(`repeat`(Vectuple3<()>.self, state: 10) { value in defer { value += 5 }; return value } == (10, 15, 20))
    #expect(`repeat`(Vectuple3<()>.self, state: "a") { state in state += "b"; return state.count } == (2, 3, 4))

    #expect(throws: 🙀.self) {
      try `repeat`(Vectuple3<()>.self, state: 0) { (count: inout Int) throws(🙀) in
        count += 1
        if count == 2 { throw 🙀() }
        return count
      }
    }

    #expect(`repeat`(Vectuple3<()>.self) { "💕" } == ("💕", "💕", "💕"))
    #expect(`repeat`((Int, Bool, Void).self) { "💕" } == ("💕", "💕", "💕"))
  }

  @Test static func _chain() {
    let tuple2 = ((00, 01), (10, 11))
    #expect(chain(tuple2.0, tuple2.1) == (00, 01, 10, 11))
    let tuple3 = appending(tuple2)((20, 21))
    #expect(chain(tuple3.0, tuple3.1, tuple3.2) == (00, 01, 10, 11, 20, 21))
    let tuple4 = appending(tuple3)((30, 31))
    #expect(chain(tuple4.0, tuple4.1, tuple4.2, tuple4.3) == (00, 01, 10, 11, 20, 21, 30, 31))
  }

  @Test static func comparable() {
    let forward = (1, 2, 3, 4, 5, 6, 7, 8)
    #expect(!(forward < forward))
    #expect(forward <= forward)
    #expect(!(forward > forward))
    #expect(forward >= forward)

    let reverse = (8, 7, 6, 5, 4, 3, 2, 1)
    #expect(forward < reverse)
    #expect(forward <= reverse)
    #expect(!(reverse < forward))
    #expect(!(reverse <= forward))
    #expect(reverse > forward)
    #expect(reverse >= forward)
    #expect(!(forward > reverse))
    #expect(!(forward >= reverse))
  }
}
