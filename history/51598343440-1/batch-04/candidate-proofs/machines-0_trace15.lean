import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨3, .zero, .blank, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
