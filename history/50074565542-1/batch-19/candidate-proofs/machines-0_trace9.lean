import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨5, .blank, .zero, .right, .left⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨5, .blank, .zero, .left, .stay⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
