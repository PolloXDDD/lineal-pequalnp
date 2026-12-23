import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨0, .blank, .one, .left, .left⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨0, .zero, .one, .left, .left⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨0, .zero, .one, .left, .stay⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨0, .blank, .blank, .left, .left⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨1, .one, .zero, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
