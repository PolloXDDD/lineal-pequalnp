import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨5, .zero, .blank, .right, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨0, .zero, .one, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
