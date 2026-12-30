import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨5, .one, .blank, .stay, .stay⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨4, .one, .blank, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
