import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨2, .one, .one, .right, .right⟩,
  ⟨3, .zero, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
