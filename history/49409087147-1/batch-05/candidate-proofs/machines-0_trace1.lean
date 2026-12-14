import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨2, .zero, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
