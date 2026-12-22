import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨3, .blank, .blank, .left, .stay⟩,
  ⟨5, .zero, .one, .right, .right⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨4, .blank, .blank, .right, .stay⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨2, .blank, .one, .left, .left⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨5, .blank, .one, .left, .right⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .left, .left⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨1, .one, .zero, .left, .right⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨3, .zero, .zero, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
