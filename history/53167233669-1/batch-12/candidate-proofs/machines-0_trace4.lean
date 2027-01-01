import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨4, .one, .blank, .left, .right⟩,
  ⟨4, .zero, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
