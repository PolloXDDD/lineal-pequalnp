import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨3, .one, .one, .left, .stay⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨2, .blank, .blank, .stay, .left⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .one, .left, .right⟩,
  ⟨1, .blank, .blank, .left, .right⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨3, .zero, .blank, .left, .stay⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨4, .blank, .one, .stay, .right⟩,
  ⟨5, .zero, .one, .stay, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨3, .zero, .zero, .right, .stay⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
