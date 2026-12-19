import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨4, .one, .blank, .left, .left⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨3, .one, .one, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
