import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨5, .one, .zero, .stay, .left⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨2, .one, .blank, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
