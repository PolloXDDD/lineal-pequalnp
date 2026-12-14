import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨0, .zero, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
