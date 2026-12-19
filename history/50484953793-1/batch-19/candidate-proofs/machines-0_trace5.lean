import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨3, .zero, .blank, .stay, .stay⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨3, .blank, .one, .left, .right⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨5, .blank, .zero, .right, .left⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨1, .blank, .zero, .stay, .stay⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨0, .blank, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
