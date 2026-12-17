import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .one, .one, .left, .right⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨5, .zero, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
