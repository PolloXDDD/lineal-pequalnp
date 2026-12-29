import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨5, .one, .blank, .stay, .stay⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨2, .blank, .zero, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
