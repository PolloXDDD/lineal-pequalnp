import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨5, .one, .blank, .stay, .stay⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
