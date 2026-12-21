import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨5, .blank, .zero, .right, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨4, .blank, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
