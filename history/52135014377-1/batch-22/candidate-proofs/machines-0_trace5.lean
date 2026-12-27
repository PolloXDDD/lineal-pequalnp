import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨0, .zero, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
