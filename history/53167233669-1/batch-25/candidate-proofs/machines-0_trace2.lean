import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨5, .zero, .zero, .left, .stay⟩,
  ⟨2, .blank, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
