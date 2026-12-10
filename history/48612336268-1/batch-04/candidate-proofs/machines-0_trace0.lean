import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
