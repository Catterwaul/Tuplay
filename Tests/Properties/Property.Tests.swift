import Testing
import Tuplé

enum Property_Tests {
  @Test static func _count() {
    #expect(count(()) == 0)
    #expect(count(1) == 1)
    #expect(count((1, 2)) == 2)
    #expect(count((1, 2, 3)) == 3)

    #expect(count(Void.self) == 0)
    #expect(count(Int.self) == 1)
    #expect(count((Int, Int).self) == 2)
    #expect(count((Int, Int, Int).self) == 3)
  }

  /// - Bug: Swift Testing no longer allows this to compile without `result`.
  @Test static func _enumerated() {
    let result = enumerated(("0️⃣", 1, 2.0)) == (
      (offset: 0, element: "0️⃣"),
      (offset: 1, element: 1),
      (offset: 2, element: 2)
    )
    #expect(result)
  }

  @Test static func _flattened() {
    let tuple2 = ((00, 01), (10, 11))
    #expect(flattened(tuple2) == (00, 01, 10, 11))
    let tuple3 = appending(tuple2)((20, 21))
    #expect(flattened(tuple3) == (00, 01, 10, 11, 20, 21))
    let tuple4 = appending(tuple3)((30, 31))
    #expect(flattened(tuple4) == (00, 01, 10, 11, 20, 21, 30, 31))
  }

  @Test static func _isEmpty() throws {
    #expect(isEmpty(Void.self))
    let void: Void = (())
    #expect(isEmpty(void))

    #expect(!isEmpty((Void, Void).self))
    let twoVoids = ((), ())
    #expect(!isEmpty(twoVoids))
  }
  
  @Test static func _first() {
    #expect(first(("one", 2)) == 2)
    #expect(first((1, "two", 3)) == 1)
    #expect(first(type: String.self, (1, "two", "three")) == "two")
    #expect(first(type: Bool.self, ("one", 2)) == nil)
    #expect(first(type: Int.self, ()) == nil)
  }

  @Test static func _prefix() {
    let tuple2 = (0, 1)
    let tuple3 = (0, 1, 2)
    #expect(prefix(tuple3) == tuple2)
    let tuple4 = (0, 1, 2, 3)
    #expect(prefix(tuple4) == tuple2)
    #expect(prefix(tuple4) == tuple3)
  }

  @Test static func removeLabels() {
    let tuple2 = (🐱: (), ())
    func ƒ(_: (🐶: some Any, some Any)) { }
    ƒ(unlabeled(tuple2))

    let tuple3 = (🐱: (), (), ())
    func ƒ(_: (🐶: some Any, some Any, some Any)) { }
    ƒ(unlabeled(tuple3))

    let tuple4 = (🐱: (), (), (), ())
    func ƒ(_: (🐶: some Any, some Any, some Any, some Any)) { }
    ƒ(unlabeled(tuple4))
  }

  @Test static func reverse() {
    #expect(reversed((1, "2")) == ("2", 1))
    #expect(reversed((1, 2, 3)) == (3, 2, 1))
    #expect(reversed((1, 2, 3, 4)) == (4, 3, 2, 1))
  }

  @Test static func _sorted() {
    #expect(sorted(2, 1) == (1, 2))
    #expect(sorted(1, 2) == (1, 2))
    #expect(sorted((2, 1)) == (1, 2))
    #expect(sorted(("b", "a")) == ("a", "b"))

    #expect(sorted(3, 1, 2) == (1, 2, 3))
    #expect(sorted(1, 2, 3) == (1, 2, 3))
    #expect(sorted(3, 2, 1) == (1, 2, 3))
    #expect(sorted((2, 3, 1)) == (1, 2, 3))
    #expect(sorted((2, 2, 1)) == (1, 2, 2))

    #expect(sorted(4, 1, 3, 2) == (1, 2, 3, 4))
    #expect(sorted(1, 2, 4, 3) == (1, 2, 3, 4))
    #expect(sorted(1, 2, 3, 4) == (1, 2, 3, 4))
    #expect(sorted(4, 3, 2, 1) == (1, 2, 3, 4))
    #expect(sorted((3, 1, 4, 2)) == (1, 2, 3, 4))
    #expect(sorted((2, 4, 1, 4)) == (1, 2, 4, 4))
    #expect(sorted(("d", "a", "c", "b")) == ("a", "b", "c", "d"))
  }

  @Test static func _suffix() {
    let tuple2 = (2, 3)
    let tuple3 = (1, 2, 3)
    #expect(suffix(tuple3) == tuple2)
    let tuple4 = (0, 1, 2, 3)
    #expect(suffix(tuple4) == tuple2)
    #expect(suffix(tuple4) == tuple3)
  }
}
