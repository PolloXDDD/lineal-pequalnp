import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨3, .one, .one, .stay, .left⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨0, .one, .blank, .right, .left⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨1, .one, .blank, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
