import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨3, .blank, .one, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
