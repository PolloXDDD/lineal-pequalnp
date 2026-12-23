import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨0, .zero, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
