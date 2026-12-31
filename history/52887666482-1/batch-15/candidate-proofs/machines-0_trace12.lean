import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨1, .zero, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
