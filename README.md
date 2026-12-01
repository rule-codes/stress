# stress

Use this package when a value is stress: force inside a material, per area. Start from `Stress`, a kind of quantity of swift-quantity, and make an amount with `Stress.amount(_:)`; it is a `Stress.Value<Scalar>`, a `Tagged<Stress, Scalar>`. Stress has the dimension of pressure and is a different kind. Pressure owns `force / area`, so that operator stays unambiguous; a stress is made only with `Stress.amount(_:)` (or from a modulus times a strain, in swift-modulus).

## Laws

- An amount of stress is stored in pascals, the coherent SI unit, and is laid out exactly as its scalar.
- Its dimension is length: -1, mass: 1, time: -2 (exponents of the base dimensions).
- Amounts of stress add, scale and compare as swift-quantity gives every kind; they never mix with another kind, even one of the same dimension.
