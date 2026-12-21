import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨5, .zero, .one, .stay, .left⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨5, .blank, .one, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
