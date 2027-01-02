import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨5, .blank, .zero, .right, .left⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨0, .blank, .blank, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
