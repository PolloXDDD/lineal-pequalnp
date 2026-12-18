import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨3, .zero, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
