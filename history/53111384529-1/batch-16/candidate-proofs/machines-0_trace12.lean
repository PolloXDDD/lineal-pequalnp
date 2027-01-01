import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨5, .one, .zero, .stay, .left⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
