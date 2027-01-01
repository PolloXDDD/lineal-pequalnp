import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨5, .zero, .blank, .stay, .left⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨4, .one, .zero, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
