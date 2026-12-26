import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨5, .zero, .blank, .stay, .left⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨1, .blank, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
