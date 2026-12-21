import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
