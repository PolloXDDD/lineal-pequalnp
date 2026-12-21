import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨2, .blank, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
