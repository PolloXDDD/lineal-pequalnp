import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨3, .zero, .one, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
