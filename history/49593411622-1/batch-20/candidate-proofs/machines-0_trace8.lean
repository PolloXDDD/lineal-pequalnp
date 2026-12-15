import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨1, .blank, .zero, .right, .right⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨4, .zero, .one, .stay, .right⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨3, .zero, .one, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
