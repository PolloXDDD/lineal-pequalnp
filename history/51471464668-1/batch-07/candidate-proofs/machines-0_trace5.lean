import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨5, .zero, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨5, .zero, .blank, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
