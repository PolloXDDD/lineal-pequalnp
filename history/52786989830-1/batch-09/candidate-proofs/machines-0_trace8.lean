import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨5, .one, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
