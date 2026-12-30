import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨3, .blank, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
