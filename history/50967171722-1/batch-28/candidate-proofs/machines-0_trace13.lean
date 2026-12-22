import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨0, .one, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
