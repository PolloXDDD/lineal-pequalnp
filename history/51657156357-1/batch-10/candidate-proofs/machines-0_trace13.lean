import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨1, .zero, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
