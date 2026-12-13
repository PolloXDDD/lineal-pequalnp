import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨2, .zero, .blank, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
