import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨5, .zero, .zero, .left, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨0, .blank, .blank, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
