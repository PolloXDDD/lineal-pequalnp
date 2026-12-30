import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨3, .one, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
