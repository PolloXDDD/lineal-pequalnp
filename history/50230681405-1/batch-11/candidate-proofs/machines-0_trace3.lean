import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨3, .one, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
