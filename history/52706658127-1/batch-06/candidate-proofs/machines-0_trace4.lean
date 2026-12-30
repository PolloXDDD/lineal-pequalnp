import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨3, .one, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
