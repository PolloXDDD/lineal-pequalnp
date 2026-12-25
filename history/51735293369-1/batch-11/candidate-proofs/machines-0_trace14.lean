import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨2, .blank, .one, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
