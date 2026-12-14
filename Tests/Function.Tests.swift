import Testing
import Tuplé

enum Function_Tests {
  @Test static func _mutateAndTransform() {
    func next<each Iterator: IteratorProtocol>(
      _ iterators: repeat each Iterator
    ) -> (repeat (mutatedCopy: each Iterator, transformed: (each Iterator).Element?)) {
      (repeat mutateAndTransform(each iterators) { $0.next() })
    }

    let step = next((1...3).makeIterator(), ["🐈", "🐅"].makeIterator())
    #expect(step.0.transformed == 1)
    #expect(step.1.transformed == "🐈")

    var advanced = step.0.mutatedCopy
    #expect(advanced.next() == 2)
  }

  @Test static func _zip() {
    #expect(
      zip((true, 1, "2"), ("3", 4, false))
      ==
      ((true, "3"), (1, 4), ("2", false))
    )
  }
}
