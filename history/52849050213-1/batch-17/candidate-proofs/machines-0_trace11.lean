import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨1, .one, .one, .stay, .left⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨3, .blank, .one, .stay, .right⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
