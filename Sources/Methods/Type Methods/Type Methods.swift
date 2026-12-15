/// Make a tuple of a given shape, by calling a closure once for each element, in order.
///
/// Only the number of elements in `tupleType` matters. Their types are ignored,
/// and don't have to match the type of what the closure makes.
///
/// To repeat a value, return it from the closure:
///
///     repeat(Vectuple3<()>.self) { "💕" } // ("💕", "💕", "💕")
///     repeat((Int, Bool, Void).self) { "💕" } // ("💕", "💕", "💕")
///
/// The closure can also keep state of its own, like a counter or an iterator:
///
///     var counter = 0
///     repeat(Vectuple3<()>.self) { defer { counter += 1 }; return counter } // (0, 1, 2)
/// - Parameters:
///   - tupleType: A tuple type with as many elements as the tuple that will be made.
///   - makeElement: Called once for each element of the tuple.
@inlinable public func `repeat`<each Element, Value, Error>(
  _ tupleType: (repeat each Element).Type = (repeat each Element).self,
  _ makeElement: () throws(Error) -> Value
) throws(Error) -> (repeat Each<Value, each Element>) {
  try (repeat { _ throws(Error) in try makeElement() } ((each Element).self))
}

/// Make a tuple of a given shape, by calling a closure once for each element, in order,
/// with state that the closure can change and that carries over from one call to the next.
///
/// Like [`sequence(state:next:)`](https://developer.apple.com/documentation/swift/sequence(state:next:)),
/// but for tuples, with the state separate from what the closure makes:
///
///     repeat(Vectuple3<()>.self, state: 10) { value in defer { value += 5 }; return value } // (10, 15, 20)
/// - Parameters:
///   - tupleType: A tuple type with as many elements as the tuple that will be made.
///   - state: The starting state. It doesn't have to be the same type as the elements.
///   - makeElement: Called once for each element of the tuple, with the state it left behind last time.
@inlinable public func `repeat`<each Element, State, Value, Error>(
  _ tupleType: (repeat each Element).Type = (repeat each Element).self,
  state: State,
  _ makeElement: (inout State) throws(Error) -> Value
) throws(Error) -> (repeat Each<Value, each Element>) {
  var state = state
  return try (repeat { _ throws(Error) in try makeElement(&state) } ((each Element).self))
}
