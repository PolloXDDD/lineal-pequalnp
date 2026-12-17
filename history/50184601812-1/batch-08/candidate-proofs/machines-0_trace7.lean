import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨5, .one, .zero, .right, .left⟩,
  ⟨5, .blank, .one, .stay, .left⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨4, .zero, .one, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
