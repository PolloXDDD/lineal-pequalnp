import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨5, .zero, .zero, .left, .left⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨3, .blank, .one, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
