import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨0, .zero, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
