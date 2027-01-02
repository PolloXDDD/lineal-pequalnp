import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨0, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .zero, .left, .stay⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨4, .zero, .blank, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
