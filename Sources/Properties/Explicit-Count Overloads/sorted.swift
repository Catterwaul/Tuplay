// MARK: - 2-tuple

/// Create a "sorted tuple".
@inlinable public func sorted<Comparable: Swift.Comparable>(
  _ comparable0: Comparable, _ comparable1: Comparable
) -> (Comparable, Comparable) {
  comparable0 <= comparable1
  ? (comparable0, comparable1)
  : (comparable1, comparable0)
}

/// Sort a 2-tuple.
@inlinable public func sorted<Comparable: Swift.Comparable>(
  _ comparables: (Comparable, Comparable)
) -> (Comparable, Comparable) {
  sorted(comparables.0, comparables.1)
}

// MARK: - 3-tuple

/// Create a "sorted tuple".
@inlinable public func sorted<Comparable: Swift.Comparable>(
  _ comparable0: Comparable, _ comparable1: Comparable, _ comparable2: Comparable
) -> (Comparable, Comparable, Comparable) {
  sorted((comparable0, comparable1, comparable2))
}

/// Sort a 3-tuple.
@inlinable public func sorted<Comparable: Swift.Comparable>(
  _ comparables: (Comparable, Comparable, Comparable)
) -> (Comparable, Comparable, Comparable) {
  let (sorted0, sorted1) = sorted(prefix(comparables))
  let comparable2 = comparables.2
  return if comparable2 < sorted0 { (comparable2, sorted0, sorted1) }
  else if comparable2 < sorted1 { (sorted0, comparable2, sorted1) }
  else { (sorted0, sorted1, comparable2) }
}

// MARK: - 4-tuple

/// Create a "sorted tuple".
@inlinable public func sorted<Comparable: Swift.Comparable>(
  _ comparable0: Comparable, _ comparable1: Comparable,
  _ comparable2: Comparable, _ comparable3: Comparable
) -> (Comparable, Comparable, Comparable, Comparable) {
  sorted((comparable0, comparable1, comparable2, comparable3))
}

/// Sort a 4-tuple.
@inlinable public func sorted<Comparable: Swift.Comparable>(
  _ comparables: (Comparable, Comparable, Comparable, Comparable)
) -> (Comparable, Comparable, Comparable, Comparable) {
  let (sorted0, sorted1, sorted2) = sorted(prefix(comparables))
  let comparable3 = comparables.3
  return if comparable3 < sorted0 { (comparable3, sorted0, sorted1, sorted2) }
  else if comparable3 < sorted1 { (sorted0, comparable3, sorted1, sorted2) }
  else if comparable3 < sorted2 { (sorted0, sorted1, comparable3, sorted2) }
  else { (sorted0, sorted1, sorted2, comparable3) }
}
