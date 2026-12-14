import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨1, .zero, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
