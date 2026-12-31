import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨1, .one, .zero, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
