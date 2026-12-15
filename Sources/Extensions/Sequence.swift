/// Tuples created from some of the elements of sequences.
public extension Sequence {
// MARK: - 2-tuple
  /// A homogeneous 2-tuple of this `Sequence`'s `Element`.
  typealias Tuple2 = Vectuple2<Element>
  
  /// A tuple containing the initial 2 elements of the sequence.
  @inlinable func tuplePrefix() throws(MissingElementsError) -> Tuple2 {
    try _tuplePrefix(shape: Tuple2.self)
  }

// MARK: - 3-tuple
  /// A homogeneous 3-tuple of this `Sequence`'s `Element`.
  typealias Tuple3 = Vectuple3<Element>

  /// A tuple containing the initial 3 elements of the sequence.
  @inlinable func tuplePrefix() throws(MissingElementsError) -> Tuple3 {
    try _tuplePrefix(shape: Tuple3.self)
  }

// MARK: - 4-tuple
  /// A homogeneous 4-tuple of this `Sequence`'s `Element`.
  typealias Tuple4 = Vectuple4<Element>

  /// A tuple containing the initial 4 elements of the sequence.
  @inlinable func tuplePrefix() throws(MissingElementsError) -> Tuple4 {
    try _tuplePrefix(shape: Tuple4.self)
  }
}

// MARK: - internal
extension Sequence {
  /// - Remark: This exists, with an explicit `shape`, because parameter packs can't yet require
  /// that all of their elements have the same type ("same-element requirements").
  @usableFromInline func _tuplePrefix<each Shape>(
    shape: (repeat each Shape).Type
  ) throws(MissingElementsError) -> (repeat Each<Element, each Shape>) {
    try `repeat`(shape, state: (iterator: makeIterator(), count: 0)) { state throws(MissingElementsError) in
      guard let element = state.iterator.next() else { throw .init(actualCount: state.count) }
      state.count += 1
      return element
    }
  }
}

// MARK: - MissingElementsError
/// A representation of there not being enough elements to populate a tuple.
public struct MissingElementsError: Error & Equatable {
  /// - Parameter actualCount: How many elements are actually present.
  @inlinable public init(actualCount: Int) {
    self.actualCount = actualCount
  }

  /// How many elements are actually present.
  @usableFromInline let actualCount: Int
}
