"""Empty editor indices without altering shared-cache hard links."""
import argparse
import os
from pathlib import Path
import tempfile


def trim(root):
    paths = sorted(root.rglob('*.ilean'))
    if not paths:
        raise ValueError(f'No editor indices under {root}')
    for path in paths:
        if path.is_symlink():
            raise ValueError(f'Refusing to replace symlink: {path}')
        previous = path.stat()
        with tempfile.NamedTemporaryFile(dir=path.parent, prefix='.ilean-', delete=False) as file:
            temporary = Path(file.name)
        try:
            os.chmod(temporary, previous.st_mode & 0o777)
            os.utime(temporary, ns=(previous.st_atime_ns, previous.st_mtime_ns))
            os.replace(temporary, path)
        finally:
            temporary.unlink(missing_ok=True)
    print(f'Emptied {len(paths)} editor indices using private files.')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--root', type=Path, default=Path('.lake'))
    trim(parser.parse_args().root)
