import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨3, .zero, .zero, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
