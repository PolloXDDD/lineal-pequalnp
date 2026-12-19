import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨2, .zero, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
