import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
