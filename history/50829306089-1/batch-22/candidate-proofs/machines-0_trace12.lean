import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨5, .blank, .zero, .right, .left⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨3, .one, .zero, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
