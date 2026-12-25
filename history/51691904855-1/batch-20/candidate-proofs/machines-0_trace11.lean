import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨4, .one, .blank, .left, .stay⟩,
  ⟨0, .one, .one, .right, .left⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨2, .one, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨3, .blank, .one, .left, .stay⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨0, .blank, .one, .right, .right⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨0, .blank, .one, .stay, .right⟩,
  ⟨3, .zero, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
