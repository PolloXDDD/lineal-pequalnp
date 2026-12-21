import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨2, .one, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
