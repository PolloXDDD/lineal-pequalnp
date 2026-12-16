import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨0, .zero, .one, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
