import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨3, .zero, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
