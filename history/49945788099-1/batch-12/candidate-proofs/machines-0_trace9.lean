import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨4, .blank, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
