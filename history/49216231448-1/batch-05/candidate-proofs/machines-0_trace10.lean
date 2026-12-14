import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨0, .zero, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
