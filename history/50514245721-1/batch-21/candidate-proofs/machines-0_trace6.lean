import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨1, .zero, .zero, .left, .left⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨1, .zero, .one, .right, .left⟩,
  ⟨3, .one, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
