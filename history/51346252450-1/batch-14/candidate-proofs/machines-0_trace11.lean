import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨4, .one, .zero, .left, .right⟩,
  ⟨1, .one, .zero, .right, .stay⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨5, .blank, .one, .right, .stay⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨3, .zero, .blank, .right, .right⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨1, .one, .one, .right, .left⟩,
  ⟨4, .one, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
