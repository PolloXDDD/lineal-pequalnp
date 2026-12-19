import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨2, .blank, .blank, .right, .stay⟩,
  ⟨2, .zero, .one, .right, .left⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨4, .blank, .zero, .stay, .left⟩,
  ⟨4, .blank, .blank, .right, .right⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨2, .zero, .one, .left, .stay⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨3, .one, .blank, .right, .left⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨5, .one, .blank, .left, .right⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨5, .blank, .zero, .right, .right⟩,
  ⟨2, .one, .zero, .right, .right⟩,
  ⟨1, .one, .zero, .stay, .left⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨4, .zero, .blank, .stay, .left⟩,
  ⟨1, .one, .one, .stay, .right⟩,
  ⟨5, .one, .one, .stay, .stay⟩,
  ⟨0, .one, .blank, .left, .left⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨3, .blank, .zero, .left, .left⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨2, .zero, .blank, .left, .left⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨5, .one, .zero, .stay, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
