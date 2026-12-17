import Omega.Machine
open Omega
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096
def m : Machine := ⟨5, [
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨5, .one, .one, .stay, .left⟩,
  ⟨5, .one, .blank, .right, .left⟩,
  ⟨0, .blank, .zero, .stay, .stay⟩,
  ⟨4, .one, .one, .left, .stay⟩,
  ⟨2, .zero, .blank, .stay, .stay⟩,
  ⟨1, .zero, .zero, .stay, .stay⟩,
  ⟨0, .zero, .zero, .right, .left⟩,
  ⟨0, .zero, .blank, .stay, .left⟩,
  ⟨0, .one, .one, .right, .right⟩,
  ⟨3, .zero, .one, .right, .stay⟩,
  ⟨3, .blank, .one, .right, .left⟩,
  ⟨6, .blank, .zero, .stay, .left⟩,
  ⟨0, .one, .one, .right, .stay⟩,
  ⟨0, .blank, .zero, .left, .left⟩,
  ⟨3, .zero, .blank, .right, .left⟩,
  ⟨5, .one, .blank, .stay, .left⟩,
  ⟨6, .zero, .one, .right, .left⟩,
  ⟨3, .zero, .blank, .left, .left⟩,
  ⟨3, .zero, .zero, .left, .right⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨2, .one, .blank, .left, .left⟩,
  ⟨0, .one, .one, .left, .left⟩,
  ⟨5, .one, .blank, .stay, .right⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨1, .zero, .blank, .stay, .stay⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨3, .zero, .one, .stay, .right⟩,
  ⟨4, .zero, .zero, .stay, .left⟩,
  ⟨6, .zero, .blank, .stay, .stay⟩,
  ⟨2, .one, .one, .left, .left⟩,
  ⟨0, .zero, .zero, .right, .stay⟩,
  ⟨4, .zero, .blank, .left, .left⟩,
  ⟨2, .blank, .zero, .stay, .stay⟩,
  ⟨2, .one, .blank, .right, .left⟩,
  ⟨4, .zero, .one, .left, .left⟩,
  ⟨2, .zero, .blank, .stay, .right⟩,
  ⟨2, .zero, .one, .stay, .right⟩,
  ⟨2, .one, .one, .left, .stay⟩,
  ⟨4, .zero, .zero, .right, .stay⟩,
  ⟨4, .zero, .blank, .left, .stay⟩,
  ⟨4, .one, .one, .right, .left⟩,
  ⟨3, .blank, .one, .left, .left⟩,
  ⟨3, .one, .one, .right, .left⟩,
  ⟨2, .one, .blank, .right, .stay⟩]⟩
def f : Formula := [[(4, false)]]
theorem encoding_match : encode f = [.one, .one, .zero, .one, .one, .one, .zero, .zero, .zero, .one, .zero, .zero] := by decide
theorem trace_match : (final m 8 8 f).state = 0 := by decide
#print axioms encoding_match
#print axioms trace_match
