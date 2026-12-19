import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨1, .blank, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
