import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨4, .one, .one, .right, .stay⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨5, .zero, .blank, .left, .stay⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨1, .one, .blank, .stay, .stay⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨5, .blank, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨1, .blank, .blank, .left, .left⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨4, .blank, .zero, .right, .stay⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨5, .zero, .blank, .right, .right⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨4, .zero, .zero, .stay, .stay⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨0, .one, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
