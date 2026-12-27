import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨4, .blank, .one, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
