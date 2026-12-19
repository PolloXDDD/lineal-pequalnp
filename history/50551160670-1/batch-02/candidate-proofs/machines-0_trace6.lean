import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨2, .blank, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨1, .blank, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
