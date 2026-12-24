extension Sequence.Scan where Base: Swift::Collection {

    public struct Index: Swift::Comparable {
        @usableFromInline
        var _next: Base.Index

        @usableFromInline
        var _result: Output?

        @inlinable
        package init(_next: Base.Index, _result: Output?) {
            self._next = _next
            self._result = _result
        }
    }
}

extension Sequence.Scan.Index where Base: Swift::Collection {

    @inlinable
    var _isEnd: Bool {
        switch _result {
        case .some: false
        case .none: true
        }
    }

    @inlinable
    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs._next == rhs._next && lhs._isEnd == rhs._isEnd
    }

    @inlinable
    public static func < (lhs: Self, rhs: Self) -> Bool {
        guard lhs._next == rhs._next else { return lhs._next < rhs._next }
        return !lhs._isEnd && rhs._isEnd
    }
}

extension Sequence.Scan.Index: Swift::Hashable
where Base: Swift::Collection, Base.Index: Swift::Hashable {

    @inlinable
    public func hash(into hasher: inout Swift::Hasher) {
        hasher.combine(_next)
        hasher.combine(_isEnd)
    }
}

extension Sequence.Scan.Index: Swift::Sendable
where Base: Swift::Collection, Base.Index: Swift::Sendable, Output: Swift::Sendable {}
