import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .one, .one, .right, .right⟩,
  ⟨2, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨2, .one, .one, .stay, .stay⟩,
  ⟨5, .one, .blank, .right, .stay⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨1, .zero, .blank, .stay, .left⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨5, .one, .blank, .right, .right⟩,
  ⟨3, .one, .zero, .right, .stay⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨3, .blank, .blank, .stay, .right⟩,
  ⟨3, .blank, .one, .stay, .stay⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨3, .blank, .zero, .left, .stay⟩,
  ⟨5, .blank, .one, .right, .left⟩,
  ⟨4, .one, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨5, .zero, .blank, .left, .left⟩,
  ⟨0, .zero, .zero, .stay, .left⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨3, .zero, .zero, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
