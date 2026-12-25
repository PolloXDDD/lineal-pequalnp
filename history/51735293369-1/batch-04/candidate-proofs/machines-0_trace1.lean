import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .one, .one, .left, .right⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨0, .one, .blank, .left, .stay⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨1, .blank, .blank, .right, .left⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨1, .one, .zero, .stay, .stay⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨5, .blank, .one, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
