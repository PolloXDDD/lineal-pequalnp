import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨4, .blank, .one, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
