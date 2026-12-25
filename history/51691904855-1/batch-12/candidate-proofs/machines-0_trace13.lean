import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨4, .zero, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
