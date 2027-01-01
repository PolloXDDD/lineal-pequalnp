import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨0, .zero, .zero, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
