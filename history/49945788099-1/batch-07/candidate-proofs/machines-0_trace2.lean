import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨4, .blank, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
