import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨0, .blank, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
