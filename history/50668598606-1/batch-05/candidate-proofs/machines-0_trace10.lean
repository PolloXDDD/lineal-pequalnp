import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨0, .blank, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
