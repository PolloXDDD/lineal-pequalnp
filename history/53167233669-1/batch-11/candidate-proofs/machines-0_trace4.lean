import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
