import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨3, .blank, .one, .right, .stay⟩,
  ⟨4, .blank, .one, .stay, .left⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨4, .zero, .blank, .right, .left⟩,
  ⟨0, .one, .zero, .stay, .left⟩,
  ⟨1, .zero, .one, .stay, .right⟩,
  ⟨3, .one, .one, .right, .right⟩,
  ⟨2, .one, .one, .stay, .right⟩,
  ⟨5, .zero, .zero, .stay, .right⟩,
  ⟨0, .zero, .blank, .left, .left⟩,
  ⟨2, .blank, .one, .right, .left⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨1, .one, .zero, .left, .stay⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨4, .blank, .zero, .left, .left⟩,
  ⟨2, .one, .blank, .stay, .right⟩,
  ⟨4, .one, .one, .stay, .stay⟩,
  ⟨4, .blank, .one, .right, .left⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨0, .zero, .one, .right, .left⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨2, .blank, .one, .left, .stay⟩,
  ⟨4, .zero, .zero, .left, .stay⟩,
  ⟨4, .blank, .blank, .stay, .left⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨4, .blank, .one, .left, .left⟩,
  ⟨0, .zero, .blank, .stay, .right⟩,
  ⟨4, .one, .blank, .right, .right⟩,
  ⟨3, .one, .blank, .stay, .left⟩,
  ⟨4, .blank, .zero, .right, .left⟩,
  ⟨4, .zero, .one, .left, .stay⟩,
  ⟨4, .zero, .one, .left, .right⟩,
  ⟨1, .zero, .blank, .left, .right⟩,
  ⟨5, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .one, .right, .right⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
