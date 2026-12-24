import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨0, .one, .blank, .left, .right⟩,
  ⟨5, .one, .blank, .stay, .stay⟩,
  ⟨5, .one, .zero, .stay, .right⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .blank, .left, .right⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨3, .blank, .zero, .left, .right⟩,
  ⟨3, .zero, .zero, .left, .stay⟩,
  ⟨3, .blank, .blank, .right, .right⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨3, .one, .zero, .right, .right⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨1, .zero, .zero, .left, .right⟩,
  ⟨2, .blank, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
