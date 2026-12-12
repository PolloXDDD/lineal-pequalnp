import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨2, .blank, .one, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
