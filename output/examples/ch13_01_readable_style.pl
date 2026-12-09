#!/usr/bin/env perl
use strict;
use warnings;
use File::Temp qw(tempfile);
my ($tmp, $path) = tempfile(UNLINK => 1);
print {$tmp} "foo\nbar\n";
close $tmp;
open(my $fh, '<', $path) or die "Не могу открыть $path: $!";
while (defined(my $line = <$fh>)) {
    print $line if $line =~ /foo/;
}
close $fh or die "Не могу закрыть: $!";
