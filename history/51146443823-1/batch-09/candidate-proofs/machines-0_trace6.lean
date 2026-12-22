import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨3, .one, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
