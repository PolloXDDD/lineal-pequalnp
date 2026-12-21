import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨1, .one, .blank, .left, .left⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
