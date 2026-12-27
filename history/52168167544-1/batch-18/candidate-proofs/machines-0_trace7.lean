import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨1, .zero, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
