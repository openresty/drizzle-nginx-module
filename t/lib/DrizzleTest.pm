package DrizzleTest;

use strict;
use warnings;

use Exporter 'import';
use IO::Socket::INET;

our @EXPORT_OK = qw(connect_timeout_peer);

sub connect_timeout_peer {
    my $listener = IO::Socket::INET->new(
        LocalAddr => '127.0.0.1',
        Proto => 'tcp',
    ) or die "cannot bind the timeout fixture: $!";

    # Fill the accept queue so subsequent TCP handshakes remain pending.
    listen($listener, 0) or die "cannot listen on the timeout fixture: $!";
    my $port = $listener->sockport;

    my $client = IO::Socket::INET->new(
        PeerAddr => '127.0.0.1',
        PeerPort => $port,
        Proto => 'tcp',
        Timeout => 1,
    ) or die "cannot fill the timeout fixture accept queue: $!";

    return ($port, $listener, $client);
}

1;
