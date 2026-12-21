import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨0, .one, .one, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨1, .one, .one, .right, .right⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨0, .zero, .one, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
