import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨5, .one, .zero, .stay, .left⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
