import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨5, .zero, .blank, .stay, .left⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨1, .zero, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
