import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨2, .one, .one, .right, .stay⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨4, .blank, .blank, .left, .left⟩,
  ⟨0, .one, .one, .stay, .stay⟩,
  ⟨3, .one, .blank, .right, .stay⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨0, .blank, .one, .left, .stay⟩,
  ⟨3, .blank, .zero, .stay, .right⟩,
  ⟨2, .blank, .blank, .stay, .right⟩,
  ⟨1, .one, .one, .right, .stay⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨3, .zero, .zero, .left, .left⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨2, .zero, .one, .right, .right⟩,
  ⟨5, .zero, .zero, .right, .right⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨3, .zero, .one, .left, .right⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨0, .zero, .zero, .right, .right⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨5, .one, .blank, .stay, .stay⟩,
  ⟨1, .blank, .one, .right, .right⟩,
  ⟨1, .blank, .one, .stay, .left⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨5, .one, .blank, .stay, .stay⟩,
  ⟨4, .zero, .zero, .left, .left⟩,
  ⟨0, .blank, .blank, .left, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
