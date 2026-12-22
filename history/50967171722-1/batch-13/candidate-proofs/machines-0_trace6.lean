import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨3, .blank, .zero, .stay, .left⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨5, .blank, .blank, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
