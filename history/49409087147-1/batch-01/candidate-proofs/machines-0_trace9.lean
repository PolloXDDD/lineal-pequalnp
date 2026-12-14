import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
