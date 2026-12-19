import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨5, .zero, .blank, .right, .right⟩,
  ⟨5, .blank, .zero, .right, .left⟩,
  ⟨5, .zero, .one, .stay, .left⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨3, .one, .blank, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
