import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨4, .blank, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
