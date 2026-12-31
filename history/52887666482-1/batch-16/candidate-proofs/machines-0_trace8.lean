import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨5, .zero, .one, .stay, .left⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
