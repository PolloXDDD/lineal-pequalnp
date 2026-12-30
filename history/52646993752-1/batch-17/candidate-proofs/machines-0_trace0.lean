import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .one, .one, .right, .left⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨5, .zero, .blank, .right, .right⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨5, .one, .blank, .stay, .stay⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨1, .zero, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
