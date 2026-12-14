/// Get around the inability to mutate parameter packs.
///
/// An element of a pack can't be changed in place, but this can change a copy of it,
/// and hand back what the change returned. Here, `next()` advances each iterator,
/// and returns the element it advanced past:
///
///     func next<each Iterator: IteratorProtocol>(
///       _ iterators: repeat each Iterator
///     ) -> (repeat (mutatedCopy: each Iterator, transformed: (each Iterator).Element?)) {
///       (repeat mutateAndTransform(each iterators) { $0.next() })
///     }
///
///     let step = next((1...3).makeIterator(), ["🐈", "🐅"].makeIterator())
///     step.0.transformed // 1
///     step.1.transformed // "🐈"
///     step.0.mutatedCopy.next() // 2
///
/// - Parameters:
///   - value: The value to copy and mutate.
///   - transform: Mutates the copy, and returns something about the mutation.
/// - Returns: The mutated copy, and what `transform` returned.
/// - Bug: [Mutating a mutable value pack is error](https://github.com/swiftlang/swift/issues/69231)
@inlinable public func mutateAndTransform<Value, Transformed, Error: Swift.Error>(
  _ value: Value,
  _ transform: (inout Value) throws(Error) -> Transformed
) throws(Error) -> (mutatedCopy: Value, transformed: Transformed) {
  var copy = value
  let transformed = try transform(&copy)
  return (copy, transformed)
}

/// A tuple of pairs built out of two underlying tuples.
///
/// - Note: Unlike `zip` for sequences, these two tuples are required to have the same count.
@_documentation(visibility: private) // DocC can't cope with this signature.
@inlinable public func zip<each Element0, each Element1>(
  _ element0: (repeat each Element0),
  _ element1: (repeat each Element1)
) -> (repeat (each Element0, each Element1)) {
  (repeat (each element0, each element1))
}
