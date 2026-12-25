import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨5, .one, .blank, .stay, .stay⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨5, .blank, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
