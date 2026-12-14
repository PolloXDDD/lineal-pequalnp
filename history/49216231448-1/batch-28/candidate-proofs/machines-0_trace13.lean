import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨5, .one, .zero, .stay, .stay⟩,
  ⟨5, .one, .zero, .left, .left⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨5, .one, .blank, .left, .left⟩,
  ⟨0, .zero, .blank, .stay, .stay⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨5, .blank, .blank, .left, .stay⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨2, .zero, .blank, .right, .left⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨3, .blank, .zero, .right, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨4, .blank, .zero, .left, .right⟩,
  ⟨1, .blank, .one, .stay, .right⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨3, .blank, .zero, .right, .left⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨0, .zero, .one, .stay, .left⟩,
  ⟨4, .zero, .blank, .stay, .right⟩,
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨5, .one, .blank, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
