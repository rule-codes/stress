import Quantity_Test_Support
import Stress
import Testing

enum `Stress Tests` {}

private enum Pressure: Quantity.Kind {
    static var dimension: Quantity.Dimension { Stress.dimension }
}

extension `Stress Tests` {
    @Suite struct `Stress is a kind of quantity in pascals` {
        @Test func `Its dimension is length: -1, mass: 1, time: -2`() {
            #expect(Stress.dimension == Quantity.Dimension(length: -1, mass: 1, time: -2))
        }

        @Test func `An amount given in pascals keeps its scalar`() {
            #expect(Stress.amount(2.5).underlying == 2.5)
        }

        @Test func `An amount is laid out exactly as its scalar`() {
            #expect(MemoryLayout<Stress.Value<Double>>.size == MemoryLayout<Double>.size)
            #expect(MemoryLayout<Stress.Value<Double>>.stride == MemoryLayout<Double>.stride)
            #expect(MemoryLayout<Stress.Value<Double>>.alignment == MemoryLayout<Double>.alignment)
        }

        @Test func `Amounts add, scale and compare as quantity gives every kind`() {
            #expect(Quantity.Laws.addition(Stress.self, 2.5, -1.25))
            #expect(Quantity.Laws.scaling(Stress.self, 2.5, by: 4.0))
            #expect(Stress.amount(1.0) < Stress.amount(2.0))
        }

        @Test func `Amounts never mix with another kind, even one of the same dimension`() {
            #expect(Pressure.dimension == Stress.dimension)
            #expect(ObjectIdentifier(Stress.Value<Double>.self) != ObjectIdentifier(Tagged<Pressure, Double>.self))
        }
    }
}
