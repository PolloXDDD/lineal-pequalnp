import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨5, .blank, .zero, .right, .left⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨5, .one, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
