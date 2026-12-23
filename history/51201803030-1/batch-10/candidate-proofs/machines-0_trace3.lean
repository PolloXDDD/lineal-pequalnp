import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨5, .one, .zero, .stay, .left⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨5, .one, .zero, .stay, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨5, .one, .zero, .stay, .left⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨0, .zero, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
