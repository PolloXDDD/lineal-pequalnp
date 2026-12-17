import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .zero, .blank, .right, .right⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨5, .zero, .blank, .stay, .left⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨4, .zero, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
