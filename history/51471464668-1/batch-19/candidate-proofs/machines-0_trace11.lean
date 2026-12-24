import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨3, .one, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
