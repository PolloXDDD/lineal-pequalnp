import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨2, .blank, .zero, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
