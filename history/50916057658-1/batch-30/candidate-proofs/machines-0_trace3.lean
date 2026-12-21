import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨2, .zero, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
