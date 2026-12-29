import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
