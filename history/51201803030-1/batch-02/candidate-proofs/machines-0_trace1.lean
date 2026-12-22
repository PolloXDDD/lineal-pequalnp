import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨1, .one, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
