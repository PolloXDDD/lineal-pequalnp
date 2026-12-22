import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .one, .one, .right, .right⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨0, .zero, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
