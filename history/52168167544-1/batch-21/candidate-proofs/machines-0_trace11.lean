import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨4, [
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨0, .zero, .one, .stay, .right⟩,
  ⟨0, .blank, .zero, .stay, .right⟩,
  ⟨3, .zero, .one, .stay, .left⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨5, .one, .one, .left, .right⟩,
  ⟨1, .one, .one, .left, .stay⟩,
  ⟨3, .zero, .one, .left, .stay⟩,
  ⟨2, .zero, .blank, .stay, .left⟩,
  ⟨3, .one, .blank, .left, .stay⟩,
  ⟨4, .blank, .blank, .right, .left⟩,
  ⟨3, .zero, .zero, .stay, .stay⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨4, .zero, .blank, .left, .right⟩,
  ⟨4, .one, .one, .stay, .left⟩,
  ⟨5, .blank, .zero, .right, .stay⟩,
  ⟨0, .one, .zero, .left, .stay⟩,
  ⟨3, .zero, .one, .right, .left⟩,
  ⟨3, .one, .blank, .stay, .stay⟩,
  ⟨2, .one, .zero, .left, .left⟩,
  ⟨5, .blank, .zero, .left, .right⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨2, .zero, .one, .right, .stay⟩,
  ⟨0, .one, .blank, .right, .stay⟩,
  ⟨3, .zero, .zero, .stay, .left⟩,
  ⟨4, .one, .blank, .stay, .stay⟩,
  ⟨2, .one, .zero, .right, .left⟩,
  ⟨5, .blank, .one, .stay, .stay⟩,
  ⟨4, .one, .blank, .right, .left⟩,
  ⟨4, .one, .one, .left, .right⟩,
  ⟨4, .one, .zero, .stay, .left⟩,
  ⟨2, .one, .one, .stay, .left⟩,
  ⟨3, .blank, .one, .right, .right⟩,
  ⟨1, .zero, .blank, .left, .stay⟩,
  ⟨5, .blank, .blank, .stay, .left⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
