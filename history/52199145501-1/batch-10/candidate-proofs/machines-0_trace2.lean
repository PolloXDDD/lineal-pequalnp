import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨1, .zero, .zero, .left, .stay⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨4, .one, .zero, .stay, .stay⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨1, .zero, .blank, .right, .right⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨5, .blank, .blank, .stay, .right⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨3, .zero, .blank, .stay, .left⟩,
  ⟨5, .blank, .one, .stay, .right⟩,
  ⟨2, .one, .one, .left, .right⟩,
  ⟨1, .one, .one, .left, .right⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨0, .blank, .one, .stay, .stay⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨5, .blank, .one, .left, .stay⟩,
  ⟨5, .zero, .blank, .stay, .left⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨0, .one, .blank, .stay, .right⟩,
  ⟨3, .blank, .blank, .stay, .left⟩,
  ⟨0, .one, .one, .left, .stay⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨1, .one, .zero, .left, .left⟩,
  ⟨1, .one, .zero, .right, .left⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨4, .blank, .blank, .left, .stay⟩,
  ⟨4, .one, .zero, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
