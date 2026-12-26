import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨5, .zero, .one, .left, .stay⟩,
  ⟨0, .one, .one, .stay, .left⟩,
  ⟨1, .one, .blank, .stay, .left⟩,
  ⟨2, .zero, .zero, .stay, .left⟩,
  ⟨4, .zero, .one, .right, .stay⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨3, .one, .one, .stay, .right⟩,
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨2, .blank, .blank, .right, .left⟩,
  ⟨1, .zero, .blank, .right, .stay⟩,
  ⟨2, .one, .zero, .right, .stay⟩,
  ⟨2, .blank, .blank, .left, .stay⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨1, .blank, .blank, .stay, .right⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨2, .zero, .one, .left, .right⟩,
  ⟨2, .one, .zero, .stay, .stay⟩,
  ⟨3, .zero, .one, .stay, .stay⟩,
  ⟨2, .zero, .blank, .left, .stay⟩,
  ⟨1, .zero, .blank, .right, .left⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨4, .zero, .zero, .left, .right⟩,
  ⟨3, .zero, .zero, .right, .right⟩,
  ⟨1, .blank, .zero, .left, .left⟩,
  ⟨0, .blank, .one, .stay, .left⟩,
  ⟨4, .zero, .one, .right, .left⟩,
  ⟨5, .blank, .blank, .right, .stay⟩,
  ⟨2, .blank, .zero, .left, .right⟩,
  ⟨0, .blank, .blank, .right, .left⟩,
  ⟨4, .one, .zero, .right, .stay⟩,
  ⟨5, .blank, .zero, .stay, .stay⟩,
  ⟨2, .one, .one, .right, .left⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨2, .one, .one, .right, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
