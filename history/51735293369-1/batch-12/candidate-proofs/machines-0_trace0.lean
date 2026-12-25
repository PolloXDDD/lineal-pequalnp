import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨4, .one, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
