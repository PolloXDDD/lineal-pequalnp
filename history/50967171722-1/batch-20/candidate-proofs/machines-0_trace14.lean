import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨4, .blank, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
