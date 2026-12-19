import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨1, .blank, .one, .left, .right⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨3, .zero, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
