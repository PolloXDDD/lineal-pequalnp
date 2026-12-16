import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨2, .one, .blank, .right, .right⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨4, .zero, .blank, .right, .right⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨3, .blank, .blank, .stay, .stay⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨2, .blank, .zero, .right, .right⟩,
  ⟨4, .zero, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
