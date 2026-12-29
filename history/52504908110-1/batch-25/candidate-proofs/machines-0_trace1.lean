import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨1, .zero, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
