import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨4, .one, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
