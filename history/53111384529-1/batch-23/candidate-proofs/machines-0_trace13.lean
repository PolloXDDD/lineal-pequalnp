import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨3, .blank, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
