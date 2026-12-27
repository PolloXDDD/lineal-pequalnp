import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨3, .one, .blank, .right, .right⟩,
  ⟨2, .blank, .blank, .stay, .stay⟩,
  ⟨1, .blank, .one, .right, .left⟩,
  ⟨2, .blank, .one, .right, .stay⟩,
  ⟨2, .blank, .zero, .right, .left⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨5, .blank, .blank, .left, .left⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨4, .zero, .one, .right, .right⟩,
  ⟨4, .blank, .one, .right, .right⟩,
  ⟨0, .one, .zero, .left, .left⟩,
  ⟨0, .blank, .zero, .stay, .left⟩,
  ⟨3, .one, .zero, .stay, .stay⟩,
  ⟨0, .zero, .blank, .right, .left⟩,
  ⟨4, .blank, .blank, .stay, .right⟩,
  ⟨5, .blank, .blank, .right, .right⟩,
  ⟨1, .one, .blank, .stay, .right⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨2, .blank, .zero, .right, .stay⟩,
  ⟨2, .one, .zero, .left, .stay⟩,
  ⟨4, .zero, .one, .stay, .left⟩,
  ⟨0, .blank, .blank, .left, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨5, .one, .one, .stay, .right⟩,
  ⟨3, .one, .zero, .stay, .right⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨3, .zero, .blank, .right, .stay⟩,
  ⟨0, .blank, .zero, .right, .stay⟩,
  ⟨0, .blank, .zero, .left, .stay⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨2, .zero, .one, .left, .left⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨4, .blank, .zero, .stay, .right⟩,
  ⟨0, .zero, .zero, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
