import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨0, .zero, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
