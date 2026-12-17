import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨5, .one, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
