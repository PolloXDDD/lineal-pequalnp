import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨5, .zero, .blank, .stay, .left⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨5, .one, .zero, .stay, .left⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .blank, .right, .stay⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨4, .one, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
