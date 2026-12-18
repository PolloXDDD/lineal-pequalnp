import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .one, .one, .left, .left⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .right, .left⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨4, .one, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
