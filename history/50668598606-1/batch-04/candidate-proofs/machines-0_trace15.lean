import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨2, .zero, .zero, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
