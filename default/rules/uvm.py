from src.base import SourceLocation, Target

SourceLocation(
    name = 'uvm-1.2',
    vcs = 'git',
    location = 'https://github.com/chipsalliance/uvm-verilator',
    revision = 'uvm-1.2',        # <-- match exact ref from git ls-remote
    license_file = 'LICENSE.txt',
)

SourceLocation(
    name = 'uvm-2020-3.2',
    vcs = 'git',
    location = 'https://github.com/chipsalliance/uvm-verilator',
    revision = 'uvm-2020-3.2',   # <-- match exact ref from git ls-remote
    license_file = 'LICENSE.txt',
)

Target(
    name = 'uvm',
    sources = [ 'uvm-1.2', 'uvm-2020-3.2' ],
    dependencies = [ 'verilator' ],
    package = 'uvm',
)

