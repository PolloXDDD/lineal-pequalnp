import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨1, .zero, .one, .stay, .left⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨5, .blank, .zero, .left, .left⟩,
  ⟨4, .zero, .blank, .stay, .stay⟩,
  ⟨5, .blank, .zero, .right, .left⟩,
  ⟨0, .one, .zero, .stay, .stay⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨0, .blank, .blank, .stay, .stay⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨1, .one, .blank, .right, .stay⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨3, .blank, .blank, .left, .right⟩,
  ⟨0, .one, .zero, .left, .right⟩,
  ⟨3, .blank, .blank, .left, .left⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨5, .one, .one, .left, .stay⟩,
  ⟨1, .zero, .zero, .right, .right⟩,
  ⟨4, .blank, .zero, .stay, .stay⟩,
  ⟨5, .one, .zero, .stay, .left⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨2, .one, .blank, .stay, .left⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨2, .one, .zero, .left, .right⟩,
  ⟨4, .one, .one, .left, .left⟩,
  ⟨1, .zero, .one, .left, .left⟩,
  ⟨5, .one, .zero, .left, .stay⟩,
  ⟨0, .one, .blank, .right, .right⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨4, .zero, .zero, .right, .right⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨3, .zero, .zero, .left, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
