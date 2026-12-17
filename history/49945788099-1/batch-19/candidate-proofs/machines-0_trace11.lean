import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨2, .one, .blank, .stay, .stay⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .zero, .right, .left⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨1, .one, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
