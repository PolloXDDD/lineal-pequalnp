import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨1, .zero, .zero, .stay, .right⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨1, .one, .zero, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
