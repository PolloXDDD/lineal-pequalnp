import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .blank, .zero, .right, .left⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨5, .zero, .one, .stay, .left⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨3, .blank, .one, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
