import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨5, .one, .zero, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
