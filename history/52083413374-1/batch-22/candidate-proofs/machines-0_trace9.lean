import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .one, .one, .left, .left⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨4, .zero, .one, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
