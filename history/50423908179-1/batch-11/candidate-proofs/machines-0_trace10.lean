import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨5, .one, .zero, .stay, .left⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨5, .zero, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
