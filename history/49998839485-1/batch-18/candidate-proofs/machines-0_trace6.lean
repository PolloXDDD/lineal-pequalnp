import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨0, .zero, .one, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
