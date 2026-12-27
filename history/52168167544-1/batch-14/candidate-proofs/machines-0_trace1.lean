import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨3, .one, .one, .right, .stay⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨4, .one, .blank, .stay, .right⟩,
  ⟨3, .zero, .zero, .right, .left⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨0, .blank, .blank, .right, .stay⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .left, .right⟩,
  ⟨1, .one, .one, .left, .left⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨2, .one, .zero, .stay, .right⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨4, .zero, .one, .stay, .stay⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨1, .zero, .one, .right, .right⟩,
  ⟨1, .blank, .blank, .right, .right⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨5, .zero, .blank, .right, .left⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨0, .one, .zero, .right, .stay⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨1, .blank, .zero, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
