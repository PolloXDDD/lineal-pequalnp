import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨5, .one, .blank, .stay, .stay⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨5, .one, .zero, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
