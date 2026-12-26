import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨2, .blank, .zero, .stay, .right⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨5, .one, .blank, .stay, .stay⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨2, .blank, .one, .stay, .left⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨1, .blank, .zero, .right, .stay⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨2, .blank, .zero, .left, .stay⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨2, .zero, .zero, .left, .left⟩,
  ⟨3, .one, .blank, .stay, .right⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨1, .zero, .zero, .right, .stay⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨0, .zero, .one, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
