import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨5, .one, .blank, .stay, .stay⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
