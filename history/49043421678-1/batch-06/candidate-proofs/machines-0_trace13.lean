import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨4, .one, .one, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
