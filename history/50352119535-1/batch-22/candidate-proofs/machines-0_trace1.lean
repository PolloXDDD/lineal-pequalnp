import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨3, .zero, .blank, .stay, .right⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨4, .one, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
