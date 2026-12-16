import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨4, .blank, .blank, .stay, .stay⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨4, .blank, .zero, .right, .right⟩,
  ⟨1, .zero, .one, .right, .stay⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨1, .zero, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
