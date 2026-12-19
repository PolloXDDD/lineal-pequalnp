import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨3, .zero, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
