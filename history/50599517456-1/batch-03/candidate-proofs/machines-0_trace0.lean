import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨5, .one, .zero, .right, .stay⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨5, .one, .blank, .stay, .stay⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨1, .blank, .zero, .left, .right⟩,
  ⟨5, .one, .zero, .right, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨0, .zero, .one, .right, .right⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨1, .zero, .one, .left, .right⟩,
  ⟨4, .one, .one, .right, .right⟩,
  ⟨1, .blank, .blank, .stay, .stay⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨0, .blank, .zero, .right, .right⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨5, .one, .blank, .left, .stay⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨5, .one, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
