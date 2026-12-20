import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨0, .one, .one, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
