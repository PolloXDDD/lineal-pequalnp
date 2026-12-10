import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨0, .one, .one, .left, .left⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨2, .one, .one, .left, .right⟩]⟩
def f : Formula := [[(1, true)], [(1, true)], [(1, true)], [(1, true)]]
theorem encoding_match : encode f = [.one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .one, .one, .one, .one, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
