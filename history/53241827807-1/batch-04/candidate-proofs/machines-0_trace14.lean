import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨3, .blank, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
