import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨0, .one, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
