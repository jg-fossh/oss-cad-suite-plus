from src.base import SourceLocation, Target

SourceLocation(
    name = 'fc4sc',
    vcs = 'git',
    location = 'https://github.com/accellera-official/fc4sc',
    revision = 'origin/master',
    license_file = 'LICENSE',
)

Target(
    name = 'fc4sc',
    sources = [ 'fc4sc' ],
    dependencies = [ 'systemc' ],
    package = 'fc4sc',
)

