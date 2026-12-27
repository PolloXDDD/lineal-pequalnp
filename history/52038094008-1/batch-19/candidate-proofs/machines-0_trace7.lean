import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨5, .zero, .one, .stay, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨2, .one, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
