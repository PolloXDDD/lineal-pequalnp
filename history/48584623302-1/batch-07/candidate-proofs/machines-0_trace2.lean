import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨2, .blank, .one, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
