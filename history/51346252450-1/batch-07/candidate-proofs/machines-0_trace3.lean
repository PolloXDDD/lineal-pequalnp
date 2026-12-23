import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨5, .zero, .one, .stay, .left⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨4, .blank, .one, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
