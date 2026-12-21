import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨1, .blank, .one, .stay, .stay⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨2, .zero, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
