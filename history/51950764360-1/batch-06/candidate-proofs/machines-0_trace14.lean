import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨5, .zero, .zero, .left, .left⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨4, .one, .one, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
