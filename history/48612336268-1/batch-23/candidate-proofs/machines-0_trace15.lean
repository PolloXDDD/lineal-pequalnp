import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨4, .zero, .zero, .stay, .right⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨4, .one, .blank, .right, .stay⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨1, .one, .zero, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
