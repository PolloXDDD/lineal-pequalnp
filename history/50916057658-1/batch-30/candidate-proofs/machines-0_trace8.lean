import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨5, .one, .blank, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
