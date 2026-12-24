import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨3, .blank, .blank, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
