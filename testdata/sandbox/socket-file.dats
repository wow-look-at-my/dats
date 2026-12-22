# A socket that is a file is not the network. A server that listens on one
# starts with the network cut, on every backend: bwrap keeps the files of the
# temp tree. The seatbelt profile allows a socket by its path.
#
# CI runs this file with the binary of its own commit (native-backends in
# .github/workflows/ci.yml). The published binary runs examples/, so a rule a
# backend gains is tested here first.
sandbox:
	network: false

tests:
	- desc: a socket file works with the network cut
	  cmd: |
		perl -MIO::Socket::UNIX -e '
			my $path = shift;
			my $server = IO::Socket::UNIX->new(Local => $path, Listen => 1) or die "listen: $!";
			my $client = IO::Socket::UNIX->new(Peer => $path) or die "connect: $!";
			print "socket-ok\n";
		' "${TMPDIR:-/tmp}/dats-socket-probe"
	  outputs:
		stdout:
			- socket-ok
