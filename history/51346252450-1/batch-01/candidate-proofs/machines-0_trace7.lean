import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .one, .one, .left, .left⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨5, .zero, .blank, .right, .right⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨2, .zero, .zero, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
