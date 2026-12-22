import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
