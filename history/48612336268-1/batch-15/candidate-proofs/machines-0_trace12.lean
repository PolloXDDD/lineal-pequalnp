import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨1, .zero, .one, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
