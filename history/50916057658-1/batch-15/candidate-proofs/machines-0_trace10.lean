import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨5, .blank, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
