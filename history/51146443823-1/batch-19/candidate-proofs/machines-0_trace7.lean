import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨5, .blank, .zero, .right, .left⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨4, .zero, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
