import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨5, .blank, .blank, .stay, .left⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨1, .blank, .zero, .right, .left⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨5, .blank, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
