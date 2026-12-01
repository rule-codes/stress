/// Stress: force inside a material, per area, stored in pascals.
public enum Stress {}

extension Stress: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: -1, mass: 1, time: -2) }
}

extension Stress {
    /// An amount of stress, its scalar in pascals.
    public typealias Value<Scalar> = Tagged<Stress, Scalar>
}
