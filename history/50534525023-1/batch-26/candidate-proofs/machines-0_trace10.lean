import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨5, .zero, .blank, .stay, .left⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨3, .one, .blank, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
