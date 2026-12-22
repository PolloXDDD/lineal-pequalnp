import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨4, .zero, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
