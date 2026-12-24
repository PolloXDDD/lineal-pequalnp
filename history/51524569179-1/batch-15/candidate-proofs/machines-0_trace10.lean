import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨2, .zero, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
