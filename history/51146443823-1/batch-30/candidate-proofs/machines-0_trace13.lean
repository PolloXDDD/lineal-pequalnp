import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .zero, .blank, .left, .right⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨5, .one, .one, .left, .left⟩,
  ⟨0, .one, .blank, .stay, .stay⟩,
  ⟨0, .one, .zero, .right, .right⟩,
  ⟨5, .zero, .zero, .stay, .left⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨3, .blank, .zero, .stay, .stay⟩,
  ⟨0, .blank, .blank, .stay, .left⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨4, .blank, .one, .stay, .stay⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨1, .zero, .zero, .right, .left⟩,
  ⟨3, .zero, .zero, .stay, .right⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨3, .blank, .one, .stay, .left⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨2, .zero, .one, .stay, .left⟩,
  ⟨3, .one, .one, .left, .left⟩,
  ⟨5, .one, .zero, .left, .right⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨5, .zero, .blank, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
