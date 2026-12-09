from src.base import SourceLocation, Target

SourceLocation(
	name = 'uvm-systemc',
	vcs = 'git',
	location = 'https://github.com/accellera-official/uvm-systemc',
	revision = '1.0-beta6',
	license_file = 'LICENSE',
)

Target(
	name = 'uvm-systemc',
	sources = [ 'uvm-systemc' ],
	dependencies = [ 'systemc' ],
	package = 'uvm-systemc',
)

