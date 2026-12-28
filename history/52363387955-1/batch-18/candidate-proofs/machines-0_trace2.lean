import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨3, .zero, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
