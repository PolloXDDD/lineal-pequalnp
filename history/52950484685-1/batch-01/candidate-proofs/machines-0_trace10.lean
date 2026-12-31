import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨0, .zero, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
