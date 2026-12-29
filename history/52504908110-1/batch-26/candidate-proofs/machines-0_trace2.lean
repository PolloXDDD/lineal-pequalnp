import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨1, .one, .zero, .right, .right⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨0, .zero, .one, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
