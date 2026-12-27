import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨0, .zero, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
