import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨0, .one, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
