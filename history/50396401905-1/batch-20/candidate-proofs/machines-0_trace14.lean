import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨5, .zero, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
