import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨0, .one, .zero, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
