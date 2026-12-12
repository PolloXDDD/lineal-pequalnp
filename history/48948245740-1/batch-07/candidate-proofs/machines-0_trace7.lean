import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨5, .zero, .zero, .left, .left⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨2, .blank, .one, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
