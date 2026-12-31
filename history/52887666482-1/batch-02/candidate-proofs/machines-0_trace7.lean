import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨3, .zero, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
