import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨4, .blank, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
