public import Ownership
public import Property

extension Property::Property.Inout
where Base: Sequence.Drain.`Protocol` & ~Copyable, Tag == Sequence.Drain {

    @inlinable
    public mutating func callAsFunction(_ body: (consuming Base.Element) -> Void) {
        Self.drain(base, body)
    }

    @inlinable
    internal static func drain(
        _ reference: borrowing Ownership.Inout<Base>,
        _ body: (consuming Base.Element) -> Void
    ) {
        reference.value.drain(body)
    }
}
