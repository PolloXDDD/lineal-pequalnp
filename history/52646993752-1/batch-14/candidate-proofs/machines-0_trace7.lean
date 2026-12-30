import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨3, .blank, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
