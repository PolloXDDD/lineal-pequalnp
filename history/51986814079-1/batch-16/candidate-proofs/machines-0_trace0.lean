import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨5, .zero, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
