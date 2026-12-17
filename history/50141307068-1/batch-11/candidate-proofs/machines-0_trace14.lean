import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨3, .zero, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
