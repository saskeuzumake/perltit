#!/usr/bin/env perl
# Глава 13. Решение задачи 13.1: привести код в порядок
use strict;
use warnings;
use File::Temp qw(tempfile);

my ($tmp, $file) = tempfile(UNLINK => 1);
print $tmp "foo line\nbar line\nanother foo\n";
close($tmp);

open(my $fh, "<", $file) or die "Не могу открыть $file: $!";

while (defined(my $line = <$fh>)) {
    print $line if $line =~ /foo/;
}
close($fh) or die "Не могу закрыть $file: $!";
