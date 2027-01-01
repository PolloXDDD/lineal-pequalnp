import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨0, .one, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
