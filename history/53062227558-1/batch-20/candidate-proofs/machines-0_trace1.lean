import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨5, .blank, .blank, .right, .left⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨2, .zero, .zero, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
