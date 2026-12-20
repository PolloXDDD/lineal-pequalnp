import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨3, .one, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
