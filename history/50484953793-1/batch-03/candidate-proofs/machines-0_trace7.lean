import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨3, .blank, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
