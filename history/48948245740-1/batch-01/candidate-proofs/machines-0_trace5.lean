import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨0, .zero, .blank, .left, .stay⟩,
  ⟨5, .zero, .blank, .left, .right⟩,
  ⟨0, .zero, .one, .stay, .stay⟩,
  ⟨3, .one, .zero, .left, .right⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨2, .blank, .zero, .left, .left⟩,
  ⟨2, .zero, .zero, .stay, .right⟩,
  ⟨1, .blank, .blank, .left, .stay⟩,
  ⟨2, .blank, .blank, .left, .right⟩,
  ⟨3, .one, .zero, .right, .left⟩,
  ⟨1, .one, .zero, .stay, .right⟩,
  ⟨4, .one, .blank, .stay, .left⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨2, .zero, .zero, .left, .right⟩,
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨4, .zero, .zero, .right, .left⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨5, .one, .one, .right, .left⟩,
  ⟨3, .one, .zero, .left, .left⟩,
  ⟨5, .zero, .one, .stay, .stay⟩,
  ⟨4, .blank, .one, .right, .stay⟩,
  ⟨1, .blank, .one, .left, .left⟩,
  ⟨2, .blank, .blank, .right, .right⟩,
  ⟨4, .one, .zero, .stay, .right⟩,
  ⟨2, .zero, .zero, .stay, .stay⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨4, .one, .zero, .right, .right⟩,
  ⟨2, .blank, .one, .stay, .stay⟩,
  ⟨1, .zero, .one, .stay, .stay⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨2, .zero, .blank, .left, .right⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨3, .zero, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
