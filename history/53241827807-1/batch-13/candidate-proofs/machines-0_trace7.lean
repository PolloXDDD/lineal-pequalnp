import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨1, .zero, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
