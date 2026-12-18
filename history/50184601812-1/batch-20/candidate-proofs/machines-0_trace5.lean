import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨1, .zero, .one, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
