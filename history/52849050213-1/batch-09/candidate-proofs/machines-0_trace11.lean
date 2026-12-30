import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨5, .zero, .blank, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
