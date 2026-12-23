import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨3, .zero, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
