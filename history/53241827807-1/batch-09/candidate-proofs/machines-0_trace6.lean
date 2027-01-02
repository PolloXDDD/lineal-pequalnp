import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨4, .one, .one, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
