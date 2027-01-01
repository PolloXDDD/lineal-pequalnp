import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨0, .zero, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
