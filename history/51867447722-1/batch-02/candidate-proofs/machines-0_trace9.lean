import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨2, .one, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
