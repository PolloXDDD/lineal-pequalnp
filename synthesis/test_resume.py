"""Regression: splitting a deterministic stream at a persisted checkpoint
must not change its later cursor, counters, elite, corpus or RNG state."""
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest

ENGINE=Path(__file__).resolve().parent/'machines.py'

class ResumeTests(unittest.TestCase):
    def run_batch(self,folder,count,resume=False):
        cmd=[sys.executable,str(ENGINE),'--seed','0','--count',str(count)]
        if resume:cmd+=['--resume','--require-checkpoint']
        subprocess.run(cmd,cwd=folder,check=True,capture_output=True,text=True)
        return json.loads((Path(folder)/'out/machines-0.json').read_text())
    def test_split_matches_uninterrupted(self):
        with tempfile.TemporaryDirectory() as whole, tempfile.TemporaryDirectory() as split:
            expected=self.run_batch(whole,500)
            self.run_batch(split,200)
            actual=self.run_batch(split,300,True)
            self.assertEqual(expected,actual)
    def test_missing_required_checkpoint_fails(self):
        with tempfile.TemporaryDirectory() as folder:
            result=subprocess.run([sys.executable,str(ENGINE),'--count','1',
                '--resume','--require-checkpoint'],cwd=folder,capture_output=True,text=True)
            self.assertNotEqual(result.returncode,0)
            self.assertIn('Missing required checkpoint',result.stderr)
if __name__=='__main__':unittest.main()
