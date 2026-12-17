import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨4, .zero, .zero, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
