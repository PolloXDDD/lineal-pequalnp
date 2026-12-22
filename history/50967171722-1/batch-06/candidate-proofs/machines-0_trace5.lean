import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨0, .zero, .blank, .right, .stay⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨5, .zero, .blank, .stay, .right⟩,
  ⟨1, .one, .one, .stay, .stay⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨2, .zero, .zero, .right, .stay⟩,
  ⟨5, .one, .one, .right, .right⟩,
  ⟨2, .zero, .one, .stay, .stay⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨5, .zero, .zero, .right, .stay⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨1, .zero, .zero, .stay, .left⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨1, .one, .blank, .right, .right⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨5, .blank, .blank, .stay, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
