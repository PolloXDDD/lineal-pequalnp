import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨0, .zero, .one, .left, .right⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
