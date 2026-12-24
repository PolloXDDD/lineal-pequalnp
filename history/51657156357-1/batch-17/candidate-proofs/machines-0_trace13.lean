import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨4, .one, .blank, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
