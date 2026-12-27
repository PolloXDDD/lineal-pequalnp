import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨0, .zero, .zero, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
