import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨2, .zero, .zero, .left, .stay⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨2, .zero, .one, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
