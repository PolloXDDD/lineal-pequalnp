import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨2, .zero, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
