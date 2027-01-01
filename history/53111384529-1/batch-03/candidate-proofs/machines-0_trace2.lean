import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨2, .blank, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
