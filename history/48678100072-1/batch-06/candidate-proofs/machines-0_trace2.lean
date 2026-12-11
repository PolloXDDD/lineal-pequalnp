import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨5, .zero, .one, .right, .left⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨3, .one, .one, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
