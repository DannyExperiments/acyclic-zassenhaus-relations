import Lean
namespace TrianglePowers

def applyRepeatedly {G : Type} (f : G → G) (x : G) : Nat → G
  | 0 => x
  | n+1 => f (applyRepeatedly f x n)

/-- Checked induction for repeated conjugation of a power of u. -/
theorem repeated_power {G : Type} (power : G → Nat → G)
    (conjV : G → G) (u : G) (a c : Nat)
    (uv : conjV u = power u a)
    (vPower : ∀ (x : G) (n : Nat), conjV (power x n) = power (conjV x) n)
    (powerPower : ∀ (x : G) (m n : Nat), power (power x m) n = power x (m*n))
    (n : Nat) :
    applyRepeatedly conjV (power u c) n = power u (c * a ^ n) := by
  induction n with
  | zero => simp [applyRepeatedly]
  | succ n ih =>
    rw [applyRepeatedly, ih, vPower, uv, powerPower, Nat.pow_succ]
    rw [Nat.mul_comm a (c * a ^ n), Nat.mul_assoc]

/-- Match the two computations after supplying the group-action and exponent rules. -/
theorem conjugation_triangle {G : Type} (power : G → Nat → G)
    (conjV conjW : G → G) (u : G) (a b c : Nat)
    (uv : conjV u = power u a)
    (uw : conjW u = power u c)
    (vPower : ∀ (x : G) (n : Nat), conjV (power x n) = power (conjV x) n)
    (wPower : ∀ (x : G) (n : Nat), conjW (power x n) = power (conjW x) n)
    (powerPower : ∀ (x : G) (m n : Nat), power (power x m) n = power x (m*n))
    (move : conjW (conjV u) = applyRepeatedly conjV (conjW u) b) :
    power u (c*a) = power u (c*a^b) := by
  calc
    power u (c*a) = power (power u c) a := (powerPower u c a).symm
    _ = conjW (power u a) := by rw [wPower, uw]
    _ = conjW (conjV u) := by rw [uv]
    _ = applyRepeatedly conjV (conjW u) b := move
    _ = power u (c*a^b) := by
      rw [uw]
      exact repeated_power power conjV u a c uv vPower powerPower b

theorem twoAdicFactors : (5 : Nat) * (5^3 - 5) = 8*75 ∧ 75 % 2 ≠ 0 := by decide

theorem threeAdicFactors : (4 : Nat) * (4^4 - 4) = 9*112 ∧ 112 % 3 ≠ 0 := by decide

end TrianglePowers
#print axioms TrianglePowers.repeated_power
#print axioms TrianglePowers.conjugation_triangle
#print axioms TrianglePowers.twoAdicFactors
#print axioms TrianglePowers.threeAdicFactors
