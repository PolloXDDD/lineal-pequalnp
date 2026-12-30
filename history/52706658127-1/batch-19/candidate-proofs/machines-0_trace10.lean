import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨1, .one, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
