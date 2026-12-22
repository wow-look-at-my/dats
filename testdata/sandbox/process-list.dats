# A command in the sandbox can ask what runs. On a Mac ps is a setuid program,
# and a sandboxed process starts none of those unless its profile lets it.
sandbox:
	network: false

tests:
	- desc: ps names a process of the sandbox
	  cmd: ps -o comm= -p $$ | grep -c bash
	  outputs:
		stdout:
			- "1"
