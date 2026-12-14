// MARK: - firstNonNil

// MARK: - without a transform

/// The first non-`nil` element in a 2-tuple.
///
/// - Parameter elements: A homogeneous tuple of optionals.
@inlinable public func firstNonNil<Wrapped>(_ elements: Vectuple2<Wrapped?>) -> Wrapped? {
  elements.0 ?? elements.1
}

/// The first non-`nil` element in a 3-tuple.
///
/// - Parameter elements: A homogeneous tuple of optionals.
@inlinable public func firstNonNil<Wrapped>(_ elements: Vectuple3<Wrapped?>) -> Wrapped? {
  firstNonNil(prefix(elements)) ?? elements.2
}

/// The first non-`nil` element in a 4-tuple.
///
/// - Parameter elements: A homogeneous tuple of optionals.
@inlinable public func firstNonNil<Wrapped>(_ elements: Vectuple4<Wrapped?>) -> Wrapped? {
  firstNonNil(prefix(elements) as Vectuple3) ?? elements.3
}

// MARK: - with a transform

/// The first non-`nil` result
/// obtained from applying the given transformation to the elements of a 2-tuple.
///
/// - Parameters:
///   - elements: A homogeneous tuple.
///   - transform: A closure that takes an element of the tuple as
///     its argument and returns an optional transformed value.
@inlinable public func firstNonNil<Element, Result, Error>(
  _ elements: Vectuple2<Element>,
  _ transform: (Element) throws(Error) -> Result?
) throws(Error) -> Result? {
  if let result = try transform(elements.0) { return result }
  return try transform(elements.1)
}

/// The first non-`nil` result
/// obtained from applying the given transformation to the elements of a 3-tuple.
///
/// - Parameters:
///   - elements: A homogeneous tuple.
///   - transform: A closure that takes an element of the tuple as
///     its argument and returns an optional transformed value.
@inlinable public func firstNonNil<Element, Result, Error>(
  _ elements: Vectuple3<Element>,
  _ transform: (Element) throws(Error) -> Result?
) throws(Error) -> Result? {
  if let result = try firstNonNil(prefix(elements), transform) { return result }
  return try transform(elements.2)
}

/// The first non-`nil` result
/// obtained from applying the given transformation to the elements of a 4-tuple.
///
/// - Parameters:
///   - elements: A homogeneous tuple.
///   - transform: A closure that takes an element of the tuple as
///     its argument and returns an optional transformed value.
@inlinable public func firstNonNil<Element, Result, Error>(
  _ elements: Vectuple4<Element>,
  _ transform: (Element) throws(Error) -> Result?
) throws(Error) -> Result? {
  if let result = try firstNonNil(prefix(elements) as Vectuple3, transform) { return result }
  return try transform(elements.3)
}

// MARK: - firstNonThrowing

// MARK: - 2-tuple

/// The first result, which does not throw an error,
/// obtained from applying the given transformation to the elements of a 2-tuple.
///
/// - Parameters:
///   - elements: A homogeneous tuple.
///   - transform: A closure that takes an element of the tuple as
///     its argument and returns a transformed value.
/// - Throws: The error from the last element's transformation, if all transformations throw errors.
@inlinable public func firstNonThrowing<Element, Result, Error>(
  _ elements: Vectuple2<Element>,
  _ transform: (Element) throws(Error) -> Result
) throws(Error) -> Result {
  do { return try transform(elements.0) }
  catch { return try transform(elements.1) }
}

// MARK: - 3-tuple

/// The first result, which does not throw an error,
/// obtained from applying the given transformation to the elements of a 3-tuple.
///
/// - Parameters:
///   - elements: A homogeneous tuple.
///   - transform: A closure that takes an element of the tuple as
///     its argument and returns a transformed value.
/// - Throws: The error from the last element's transformation, if all transformations throw errors.
@inlinable public func firstNonThrowing<Element, Result, Error>(
  _ elements: Vectuple3<Element>,
  _ transform: (Element) throws(Error) -> Result
) throws(Error) -> Result {
  do { return try firstNonThrowing(prefix(elements), transform) }
  catch { return try transform(elements.2) }
}

// MARK: - 4-tuple

/// The first result, which does not throw an error,
/// obtained from applying the given transformation to the elements of a 4-tuple.
///
/// - Parameters:
///   - elements: A homogeneous tuple.
///   - transform: A closure that takes an element of the tuple as
///     its argument and returns a transformed value.
/// - Throws: The error from the last element's transformation, if all transformations throw errors.
@inlinable public func firstNonThrowing<Element, Result, Error>(
  _ elements: Vectuple4<Element>,
  _ transform: (Element) throws(Error) -> Result
) throws(Error) -> Result {
  do { return try firstNonThrowing(prefix(elements) as Vectuple3, transform) }
  catch { return try transform(elements.3) }
}
