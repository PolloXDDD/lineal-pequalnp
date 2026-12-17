import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .blank, .blank, .right, .right⟩,
  ⟨5, .zero, .one, .left, .right⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨3, .blank, .zero, .right, .right⟩,
  ⟨0, .blank, .blank, .stay, .right⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨2, .one, .blank, .left, .stay⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨4, .one, .zero, .right, .left⟩,
  ⟨3, .one, .one, .left, .right⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨4, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨5, .one, .one, .right, .stay⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨0, .zero, .one, .right, .stay⟩,
  ⟨4, .blank, .zero, .left, .stay⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨2, .blank, .zero, .stay, .left⟩,
  ⟨2, .blank, .one, .left, .right⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨4, .blank, .one, .left, .stay⟩,
  ⟨5, .blank, .zero, .stay, .right⟩,
  ⟨1, .blank, .blank, .stay, .left⟩,
  ⟨2, .zero, .zero, .right, .left⟩,
  ⟨4, .one, .zero, .left, .stay⟩,
  ⟨3, .one, .zero, .left, .stay⟩,
  ⟨1, .zero, .blank, .left, .left⟩,
  ⟨5, .blank, .one, .left, .left⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨0, .one, .zero, .stay, .right⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨5, .zero, .one, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
