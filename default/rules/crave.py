from src.base import SourceLocation, Target

SourceLocation(
    name = 'crave',
    vcs = 'git',
    location = 'https://github.com/accellera-official/crave',
    revision = 'origin/master',
    license_file = 'LICENSE',
)

Target(
    name = 'crave',
    sources = [ 'crave' ],
	dependencies = [ 'systemc', 'uvm-systemc' ],
    package = 'crave',
)
