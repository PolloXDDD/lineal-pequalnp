import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨2, .blank, .blank, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
