import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨1, .one, .one, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
