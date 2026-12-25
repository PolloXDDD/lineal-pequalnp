import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
