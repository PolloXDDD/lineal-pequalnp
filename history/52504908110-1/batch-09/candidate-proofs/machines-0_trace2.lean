import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨2, .one, .one, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
