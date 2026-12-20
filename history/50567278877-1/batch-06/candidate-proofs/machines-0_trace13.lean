import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨3, .blank, .blank, .right, .stay⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨4, .one, .one, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
