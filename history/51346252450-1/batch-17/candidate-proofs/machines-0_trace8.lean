import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨2, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨3, .zero, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
