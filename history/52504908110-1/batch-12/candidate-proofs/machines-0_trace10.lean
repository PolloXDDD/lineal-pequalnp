import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨5, .blank, .zero, .stay, .left⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨5, .blank, .zero, .right, .left⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨5, .zero, .one, .left, .left⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨4, .one, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
