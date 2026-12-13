import Mathlib.Data.Fin.Basic

structure SikoraKucTournament (n : Nat) where
  arc : Fin n → Fin n → Bool
  loopless : ∀ u, arc u u = false
  oppositeArcs : ∀ u v, u ≠ v → arc u v ≠ arc v u

def sikoraKucVertexSubsets : (n : Nat) → List (List (Fin n))
  | 0 => [[]]
  | n + 1 =>
    let withoutFirst := (sikoraKucVertexSubsets n).map (fun xs => xs.map Fin.succ)
    let first : Fin (n + 1) := ⟨0, Nat.zero_lt_succ n⟩
    withoutFirst ++ withoutFirst.map (fun xs => first :: xs)

def sikoraKucInDegree {n : Nat} (T : SikoraKucTournament n)
    (vertices : List (Fin n)) (u : Fin n) : Nat :=
  (vertices.filter (fun v => T.arc v u)).length

def sikoraKucHasEqualInDegreeParity {n : Nat} (T : SikoraKucTournament n)
    (vertices : List (Fin n)) : Bool :=
  match vertices.map (fun u => sikoraKucInDegree T vertices u % 2) with
  | [] => true
  | parity :: rest => rest.all (fun d => d == parity)

def sikoraKucEqualInDegreeParityCount {n : Nat} (T : SikoraKucTournament n)
    (m : Nat) : Nat :=
  ((sikoraKucVertexSubsets n).filter
    (fun vertices => (vertices.length == m) && sikoraKucHasEqualInDegreeParity T vertices)).length

def sikoraKucBinomial : Nat → Nat → Nat
  | 0, m => if m = 0 then 1 else 0
  | n + 1, 0 => 1
  | n + 1, m + 1 => sikoraKucBinomial n m + sikoraKucBinomial n (m + 1)

def wishpool_target_prop : Prop :=
  ∃ C : Nat, 0 < C ∧
    ∀ m : Nat, m % 2 = 1 →
      ∀ p q : Nat, 0 < p → 0 < q →
        ∃ N : Nat, ∀ n : Nat, N ≤ n →
          ∀ T : SikoraKucTournament n,
            let scale : Nat := 2 ^ (m - 1)
            q * scale * sikoraKucEqualInDegreeParityCount T m ≤
              q * C * sikoraKucBinomial n m + p * scale * n ^ m
