import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨3, .blank, .zero, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
