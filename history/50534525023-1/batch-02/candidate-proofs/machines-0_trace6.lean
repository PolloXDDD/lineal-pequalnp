import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨5, .zero, .zero, .stay, .stay⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨4, .zero, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
