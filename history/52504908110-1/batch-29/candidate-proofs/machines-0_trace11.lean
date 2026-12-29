import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨5, .one, .one, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
