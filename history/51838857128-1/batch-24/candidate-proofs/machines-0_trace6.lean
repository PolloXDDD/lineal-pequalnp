import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨1, .blank, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨0, .zero, .zero, .left, .right⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨0, .blank, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
