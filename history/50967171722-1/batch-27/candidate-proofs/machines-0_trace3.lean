import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨1, .zero, .blank, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
