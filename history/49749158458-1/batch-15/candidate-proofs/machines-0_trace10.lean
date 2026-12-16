import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨5, .zero, .one, .stay, .left⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨5, .blank, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
