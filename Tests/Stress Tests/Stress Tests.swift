import Stress
import Testing

enum `Stress Tests` {}

extension `Stress Tests` {
    @Suite struct `Stress is a kind of quantity in pascals` {
        @Test func `Its dimension is length: -1, mass: 1, time: -2`() {
            #expect(Stress.dimension == Quantity.Dimension(length: -1, mass: 1, time: -2))
        }

        @Test func `An amount given in pascals keeps its scalar`() {
            #expect(Stress.amount(2.5).underlying == 2.5)
        }
    }
}
