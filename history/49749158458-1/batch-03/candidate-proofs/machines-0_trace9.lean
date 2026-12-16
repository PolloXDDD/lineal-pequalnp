import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨3, .one, .zero, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
