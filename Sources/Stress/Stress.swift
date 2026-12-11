@frozen public enum Stress {}

extension Stress: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: -1, mass: 1, time: -2) }
}

extension Stress {
    public typealias Value<Scalar> = Tagged<Stress, Scalar>
}
