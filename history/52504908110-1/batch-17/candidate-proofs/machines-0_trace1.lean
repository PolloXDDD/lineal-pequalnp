import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨5, .zero, .one, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨4, .one, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
