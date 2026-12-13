import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨3, .one, .one, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
