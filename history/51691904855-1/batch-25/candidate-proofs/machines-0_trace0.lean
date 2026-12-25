import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨1, .zero, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
