import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨3, .one, .zero, .stay, .left⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨2, .blank, .one, .right, .right⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨2, .zero, .blank, .right, .right⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨0, .blank, .one, .right, .stay⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨1, .blank, .one, .left, .stay⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨5, .zero, .blank, .stay, .stay⟩,
  ⟨3, .one, .one, .stay, .stay⟩,
  ⟨3, .zero, .one, .left, .left⟩,
  ⟨1, .zero, .one, .left, .stay⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨0, .blank, .one, .left, .right⟩,
  ⟨3, .blank, .zero, .left, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
