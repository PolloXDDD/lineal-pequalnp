import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨5, .zero, .blank, .stay, .left⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨1, .one, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
