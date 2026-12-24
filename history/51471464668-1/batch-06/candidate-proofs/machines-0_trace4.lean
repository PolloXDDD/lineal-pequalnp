import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
