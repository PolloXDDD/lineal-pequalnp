import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨2, .zero, .zero, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
