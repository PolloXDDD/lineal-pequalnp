import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨1, .one, .blank, .left, .stay⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨1, .one, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
