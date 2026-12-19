import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨3, .zero, .one, .right, .right⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨1, .zero, .blank, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨0, .zero, .blank, .right, .right⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨5, .one, .zero, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
