import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨3, .one, .one, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
