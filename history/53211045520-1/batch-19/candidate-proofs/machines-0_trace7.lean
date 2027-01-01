import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨0, .zero, .blank, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
