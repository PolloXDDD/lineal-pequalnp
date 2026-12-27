import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .zero, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
