import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .one, .one, .left, .right⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨5, .blank, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
