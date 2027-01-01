import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .zero, .blank, .left, .right⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨2, .one, .blank, .right, .stay⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨0, .zero, .zero, .left, .left⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨2, .blank, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
