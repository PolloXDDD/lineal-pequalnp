import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨5, .blank, .zero, .right, .left⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨5, .zero, .zero, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
