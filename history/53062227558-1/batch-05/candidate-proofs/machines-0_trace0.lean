import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨1, .one, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
