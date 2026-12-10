import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨3, [
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨4, .zero, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
