"""Standard-library smoke test: run with python3 tests/test_setup.py."""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]
SCRIPT = ROOT / "scripts/new-prototype.py"


class SetupTest(unittest.TestCase):
    def test_parallel_and_templates(self):
        with tempfile.TemporaryDirectory() as temp:
            def create(kind):
                result = subprocess.run(
                    [sys.executable, str(SCRIPT), temp, "--name", "review", "--template", kind],
                    check=True, capture_output=True, text=True,
                )
                return Path(result.stdout.strip())

            kinds = ["starter", "table", "dialog", "dashboard", "starter", "starter"]
            with ThreadPoolExecutor(max_workers=6) as pool:
                paths = list(pool.map(create, kinds))
            self.assertEqual(len(set(paths)), len(kinds))
            for path in paths:
                self.assertEqual(path.parent.parent, Path(temp).resolve())
                self.assertIn('href="bootstrap/bootstrap.min.css"', path.read_text(encoding="utf-8"))
                for name in ("bootstrap.min.css", "LICENSE"):
                    self.assertEqual((path.parent / "bootstrap" / name).read_bytes(),
                                     (ROOT / "templates/bootstrap" / name).read_bytes())
            original = paths[0].read_bytes()
            create("starter")
            self.assertEqual(paths[0].read_bytes(), original)
            invalid = subprocess.run([sys.executable, str(SCRIPT), temp, "--name", "../escape"], capture_output=True)
            self.assertNotEqual(invalid.returncode, 0)


if __name__ == "__main__":
    unittest.main()
