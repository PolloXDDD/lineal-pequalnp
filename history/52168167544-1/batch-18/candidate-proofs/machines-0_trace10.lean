import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨2, .zero, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
