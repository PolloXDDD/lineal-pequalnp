import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨4, .blank, .blank, .left, .right⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .one, .right, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨4, .one, .zero, .left, .left⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨0, .one, .blank, .stay, .left⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨5, .zero, .blank, .right, .stay⟩,
  ⟨1, .one, .blank, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
