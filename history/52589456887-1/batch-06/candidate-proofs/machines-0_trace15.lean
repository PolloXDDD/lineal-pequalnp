import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨1, .zero, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
