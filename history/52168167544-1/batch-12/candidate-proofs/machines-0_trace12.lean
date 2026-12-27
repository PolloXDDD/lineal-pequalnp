import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨5, .blank, .blank, .left, .right⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨0, .zero, .zero, .left, .stay⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨0, .zero, .zero, .stay, .right⟩,
  ⟨1, .blank, .zero, .stay, .right⟩,
  ⟨3, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨0, .zero, .zero, .stay, .stay⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨5, .zero, .zero, .left, .right⟩,
  ⟨4, .blank, .one, .left, .right⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨5, .zero, .zero, .right, .left⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨2, .zero, .zero, .right, .right⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨3, .one, .blank, .left, .right⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨3, .blank, .zero, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
