from src.base import SourceLocation, Target

SourceLocation(
    name = 'systemc',
    vcs = 'git',
    location = 'https://github.com/accellera-official/systemc',
    revision = '3.0.3',
    license_file = 'LICENSE',
)

Target(
    name = 'systemc',
    sources = [ 'systemc' ],
    package = 'systemc',
)
