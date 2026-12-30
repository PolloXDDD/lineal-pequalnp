import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨5, .zero, .blank, .right, .right⟩,
  ⟨5, .zero, .blank, .stay, .left⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨5, .zero, .one, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
