import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨0, .blank, .one, .right, .left⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨0, .one, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
