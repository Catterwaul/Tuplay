import Testing
import Tuplé

enum InstanceMethod_Tests {
  @Test static func _callAsFunction() throws {
    struct 🇪🇨: Equatable {
      // MARK: Equatables
      let eq = "🎛"
      let u = 1.0 / 1_000_000
      let al = 13
      let s = "💰"

      let breaksEquatableSynthesis: Void = ()

      static func == (ecuador0: Self, ecuador1: Self) -> Bool {
        let getProperties = callAsFunction(
          (\Self.eq as (_) -> _, \.u, \.al, \.s)
        )
        return getProperties(ecuador0) == getProperties(ecuador1)
      }
    }

    #expect(🇪🇨() == 🇪🇨())

    let getThrowingProperties = (
      \.eq as (🇪🇨) throws -> _,
      \.u as (🇪🇨) -> _,
      \.al as (🇪🇨) -> _,
      \.s as (🇪🇨) -> _
    )

    _ = try callAsFunction(getThrowingProperties)(🇪🇨())
  }

  @Test static func _firstNonNil() {
    #expect(firstNonNil((1, 2)) { $0 == 1 ? nil : "\($0)" } == "2")
    #expect(firstNonNil((1, 2)) { "\($0)" } == "1")
    #expect(firstNonNil((1, 2)) { _ in nil as String? } == nil)

    #expect(firstNonNil((nil, 2)) == 2)
    #expect(firstNonNil((1, 2)) == 1)
    #expect(firstNonNil((nil, nil as Int?)) == nil)

    func odd(_ number: Int) -> String? { number.isMultiple(of: 2) ? nil : "\(number)" }
    #expect(firstNonNil((2, 4, 5), odd) == "5")
    #expect(firstNonNil((1, 3, 5), odd) == "1")
    #expect(firstNonNil((2, 4, 6), odd) == nil)
    #expect(firstNonNil((2, 4, 6, 7), odd) == "7")
    #expect(firstNonNil((2, 3, 6, 7), odd) == "3")
    #expect(firstNonNil((2, 4, 6, 8), odd) == nil)

    #expect(firstNonNil((nil, nil, 3)) == 3)
    #expect(firstNonNil((nil, 2, 3)) == 2)
    #expect(firstNonNil((nil, nil, nil as Int?)) == nil)
    #expect(firstNonNil((nil, nil, nil, 4)) == 4)
    #expect(firstNonNil((nil, 2, nil, 4)) == 2)
    #expect(firstNonNil((nil, nil, nil, nil as Int?)) == nil)

    struct 🙀: Error { }
    #expect(throws: 🙀.self) {
      try firstNonNil((1, 2, 3, 4)) { (_: Int) throws(🙀) -> Int? in throw 🙀() }
    }
  }

  @Test static func _firstNonThrowing() {
    struct 🙀: Error & Equatable { let number: Int }

    func throwOdd(_ number: Int) throws(🙀) -> Int {
      guard number.isMultiple(of: 2) else { throw 🙀(number: number) }
      return number
    }

    #expect(throws: Never.self) { try firstNonThrowing((2, 1), throwOdd) }
    #expect((try? firstNonThrowing((2, 1), throwOdd)) == 2)
    #expect((try? firstNonThrowing((1, 4), throwOdd)) == 4)
    #expect(throws: 🙀(number: 3)) { try firstNonThrowing((1, 3), throwOdd) }

    #expect((try? firstNonThrowing((1, 3, 4), throwOdd)) == 4)
    #expect((try? firstNonThrowing((2, 3, 5), throwOdd)) == 2)
    #expect(throws: 🙀(number: 5)) { try firstNonThrowing((1, 3, 5), throwOdd) }

    #expect((try? firstNonThrowing((1, 3, 5, 6), throwOdd)) == 6)
    #expect((try? firstNonThrowing((1, 4, 5, 7), throwOdd)) == 4)
    #expect(throws: 🙀(number: 7)) { try firstNonThrowing((1, 3, 5, 7), throwOdd) }
  }

  @Test static func _forEach() throws {
    var value = 0
    func add(_ summand: Int) { value += summand }
    forEach((1, 2))((add, add))
    #expect(value == 3)

    forEach(1, add)
    #expect(value == 4)
  }

  @Test static func _map_transforms() throws {
    #expect(map((1, "1"), transforms: { $0 + 1 }, { $0 + "2" }) == (2, "12"))
  }

  @Test static func _map_vectuple() throws {
    let tuple4 = (0, 1, 2, 3)

    #expect(
      map(tuple4)() { $0 + 1 } == (1, 2, 3, 4)
    )
    #expect(
      map(prefix(tuple4))() { $0 + 1 } == (1, 2, 3)
    )
    #expect(
      map(prefix(suffix(tuple4)))() { $0 + 1 } == (2, 3)
    )

    func add1(_ int: Int) throws -> Int { int + 1 }
    #expect(
      try map(tuple4)(add1) == (1, 2, 3, 4)
    )
  }

  @Test static func _prepending() throws {
    #expect(prepending(())("🐈‍⬛") == "🐈‍⬛")
    #expect(prepending((2, 3.0))("1️⃣") == ("1️⃣", 2, 3))
  }

  @Test static func _repeat() throws {
    let value = "💰"
    #expect(isEmpty(`repeat`(())(value)))
    #expect(`repeat`((true, 2, "3️⃣"))(value) == (value, value, value))
  }
}
